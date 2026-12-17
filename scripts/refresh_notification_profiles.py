"""Remove obsolete App Store profiles only for this app's notification extension."""
import base64
import json
import os
from pathlib import Path
import plistlib
import re
import subprocess

APP = "com.bra.b3llm0nts7st3ms"
EXTENSION = APP + ".NotificationService"
GROUP = "group." + APP
TEAM = "9D3B2A7S7D"


def resources(*args):
    result = json.loads(subprocess.check_output(["app-store-connect", *args, "--json"]))
    if isinstance(result, dict):
        result = result.get("data", [result])
    if not isinstance(result, list):
        raise ValueError("Unexpected App Store Connect response")
    return result


def resource_id(item):
    if not re.fullmatch(r"[A-Za-z0-9-]+", item["id"]):
        raise ValueError("Unexpected Apple resource ID")
    return item["id"]


def obsolete(profile):
    attrs = profile["attributes"]
    if attrs["profileType"] != "IOS_APP_STORE":
        raise ValueError("Unexpected provisioning profile type")
    if attrs["profileState"] in ("INVALID", "EXPIRED"):
        return True
    content = base64.b64decode(attrs["profileContent"])
    decoded = subprocess.check_output(["security", "cms", "-D"], input=content)
    entitlements = plistlib.loads(decoded)["Entitlements"]
    if (entitlements["com.apple.developer.team-identifier"] != TEAM or
            entitlements["application-identifier"].partition(".")[2].lower() != EXTENSION.lower()):
        raise ValueError("Unexpected team or application identifier")
    return GROUP not in entitlements.get("com.apple.security.application-groups", [])


def main():
    if os.environ["EXTENSION_BUNDLE_ID"] != EXTENSION or os.environ["BUNDLE_ID"] != APP:
        raise ValueError("Unexpected bundle IDs")
    # Do not rely on the CLI's case-sensitive strict filter for discovery.
    bundles = resources("bundle-ids", "list", "--platform", "IOS")
    children = [b for b in bundles
                if b["attributes"]["identifier"].lower().startswith(APP + ".")]
    matches = [b for b in children
               if b["attributes"]["identifier"].lower() == EXTENSION.lower()]
    if len(matches) != 1:
        visible = ", ".join(b["attributes"]["identifier"] for b in children) or "none"
        raise SystemExit(f"Expected one iOS App ID for {EXTENSION}, found {len(matches)}. "
                         f"Visible child IDs: {visible}. Check registration and API key access "
                         f"for team {TEAM}. No profiles deleted.")
    bundle = matches[0]
    identifier = bundle["attributes"]["identifier"]
    print(f"Using registered extension ID: {identifier}", flush=True)
    if identifier != EXTENSION:
        # The extension derives its App Group from the exact parent ID.
        if not identifier.startswith(APP + ".") or not os.getenv("CM_BUILD_DIR"):
            raise SystemExit("Check extension ID case before signing. No profiles deleted.")
        project = Path(os.environ["CM_BUILD_DIR"]) / "214BellmontSystems.xcodeproj/project.pbxproj"
        original = project.read_text()
        setting = f"PRODUCT_BUNDLE_IDENTIFIER = {EXTENSION};"
        if setting not in original:
            raise SystemExit("Extension build setting not found. No profiles deleted.")
        project.write_text(original.replace(setting, f"PRODUCT_BUNDLE_IDENTIFIER = {identifier};"))
    profiles = resources("bundle-ids", "profiles", "--bundle-ids", resource_id(bundle),
                         "--type", "IOS_APP_STORE")
    # Validate the entire response before making any changes.
    outdated = [resource_id(p) for p in profiles if obsolete(p)]
    for profile_id in outdated:
        print(f"Removing obsolete NotificationService profile {profile_id}", flush=True)
        subprocess.run(["app-store-connect", "profiles", "delete", profile_id], check=True)
    subprocess.run(["app-store-connect", "fetch-signing-files", identifier,
                    "--strict-match-identifier", "--type", "IOS_APP_STORE", "--create"], check=True)


if __name__ == "__main__":
    main()
