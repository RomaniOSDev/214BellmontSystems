"""Remove obsolete App Store profiles only for this app's notification extension."""
import base64
import json
import os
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
            entitlements["application-identifier"].partition(".")[2] != EXTENSION):
        raise ValueError("Unexpected team or application identifier")
    return GROUP not in entitlements.get("com.apple.security.application-groups", [])


def main():
    if os.environ["EXTENSION_BUNDLE_ID"] != EXTENSION or os.environ["BUNDLE_ID"] != APP:
        raise ValueError("Unexpected bundle IDs")
    bundles = resources("bundle-ids", "list", "--bundle-id-identifier", EXTENSION,
                        "--strict-match-identifier")
    if len(bundles) != 1 or bundles[0]["attributes"]["identifier"] != EXTENSION:
        raise ValueError("Check NotificationService registration in Apple Developer")
    profiles = resources("bundle-ids", "profiles", "--bundle-ids", resource_id(bundles[0]),
                         "--type", "IOS_APP_STORE")
    # Validate the entire response before making any changes.
    outdated = [resource_id(p) for p in profiles if obsolete(p)]
    for profile_id in outdated:
        print(f"Removing obsolete NotificationService profile {profile_id}", flush=True)
        subprocess.run(["app-store-connect", "profiles", "delete", profile_id], check=True)


if __name__ == "__main__":
    main()
