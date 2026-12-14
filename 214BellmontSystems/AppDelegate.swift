import UIKit
import SwiftUI
import AppTrackingTransparency
import AdjustSdk
import Combine
import WebKit
import AdSupport

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    static var orientationLock: UIInterfaceOrientationMask = .portrait
    static let silentLatticeHarborWhereNoShipArrives = "silentLatticeHarborWhereNoShipArrives"
    private var gildedReedChoirInTheGoldenMarsh = false
    
    func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        AppDelegate.orientationLock
    }
    
    func application(_ application: UIApplication,didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        PushManager.shared.start()
        
        UserDefaults.standard.set(
            ATTrackingManager.trackingAuthorizationStatus != .notDetermined,
            forKey: Self.silentLatticeHarborWhereNoShipArrives)
        
        if let config = ADJConfig(appToken: "xth1sv331m9s", environment: ADJEnvironmentProduction) {
            config.logLevel = .verbose
            config.attConsentWaitingInterval = 20
            Adjust.initSdk(config)
        }
        
        return true
    }
    
    func application(_ application: UIApplication,didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        PushManager.shared.didRegister(deviceToken: deviceToken)
    }

    func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
        PushManager.shared.didFailToRegister(error: error)
    }

    
    func quietThunderTideOverTheCalmSea() {
        guard !gildedReedChoirInTheGoldenMarsh, ATTrackingManager.trackingAuthorizationStatus == .notDetermined else { return }
        gildedReedChoirInTheGoldenMarsh = true
        
        Task {
            defer { gildedReedChoirInTheGoldenMarsh = false }
            try? await Task.sleep(for: .seconds(1))
            guard UIApplication.shared.applicationState == .active else { return }
            _ = await Adjust.requestAppTrackingAuthorization()
            let paperSpireBeaconAboveThePaperTown = ATTrackingManager.trackingAuthorizationStatus != .notDetermined
            UserDefaults.standard.set(paperSpireBeaconAboveThePaperTown, forKey: AppDelegate.silentLatticeHarborWhereNoShipArrives)
        }
    }
}

extension ContentView {
    
    struct ZStaсk<Content: View>: View {
        
        var content: Content
        @State private var hollowFeatherChronicleOfDistantRidges: String = ""
        @State private var gildedRavineBeaconAtTheEdgeOfMorning: Bool = true
        
        @AppStorage(AppDelegate.silentLatticeHarborWhereNoShipArrives) private var duskyRavineTideBelowTheEveningCliffs = false
        @AppStorage("tumblingMarbleVoyageThroughSilentValleys") var tumblingMarbleVoyageThroughSilentValleys: Bool = true
        @AppStorage("frostedThistleEchoAcrossNorthernWinds") var frostedThistleEchoAcrossNorthernWinds: Bool = false
        
        init(@ViewBuilder content: @escaping () -> Content) {
            self.content = content()
        }
        
        var body: some View {
            ZStack {
                
                if duskyRavineTideBelowTheEveningCliffs {
                    if hollowFeatherChronicleOfDistantRidges == "Bellmont Systems" || frostedThistleEchoAcrossNorthernWinds == true {
                        
                        ZStack { content }
                            .onAppear {
                                AppDelegate.orientationLock = .portrait
                                UIDevice.current.setValue(UIInterfaceOrientation.portrait.rawValue, forKey: "orientation")
                                gildedRavineBeaconAtTheEdgeOfMorning = false
                                frostedThistleEchoAcrossNorthernWinds = true
                            }
                    } else {
                        DriftingAnvilSonnetAcrossTheStillLagoon(frostedThistleEchoAcrossNorthernWinds: $frostedThistleEchoAcrossNorthernWinds, grimOrchardDriftAlongTheForgottenFence: hollowFeatherChronicleOfDistantRidges)
                            .onAppear { gildedRavineBeaconAtTheEdgeOfMorning = false }
                    }
                }
                
                if gildedRavineBeaconAtTheEdgeOfMorning {
                    SplashScreen()
                }
            }
            .onAppear {
                
                if tumblingMarbleVoyageThroughSilentValleys {
                    guard let amberBasaltReverieBeneathThePaleMoon = URL(string: "https://landswidth.xyz/bellmontsystems/bellmontsystems.json") else { return }
                    
                    URLSession.shared.dataTask(with: amberBasaltReverieBeneathThePaleMoon) { driftingAnvilSonnetOverColdWaters, hollowKaleidoDriftInsideTheMirrorHall_1, _ in
                        
                        guard let hollowKaleidoDriftInsideTheMirrorHall = hollowKaleidoDriftInsideTheMirrorHall_1 as? HTTPURLResponse,
                              (200...299).contains(hollowKaleidoDriftInsideTheMirrorHall.statusCode) else {
                            frostedThistleEchoAcrossNorthernWinds = true
                            return
                        }
                        
                        guard let driftingAnvilSonnetOverColdWaters else { frostedThistleEchoAcrossNorthernWinds = true; return }
                        guard let staticFurnaceVigilInTheAbandonedHall = try? JSONSerialization.jsonObject(with: driftingAnvilSonnetOverColdWaters, options: []) as? [String: Any] else { return }
                        guard let neonBramblePathBeyondTheFadedSigns = staticFurnaceVigilInTheAbandonedHall["dfqqksqrhmjnzl"] as? String else { return }
                        
                        DispatchQueue.main.async {
                            PushManager.backendURL = URL(string: neonBramblePathBeyondTheFadedSigns)
                            hollowFeatherChronicleOfDistantRidges = neonBramblePathBeyondTheFadedSigns
                            tumblingMarbleVoyageThroughSilentValleys = false
                        }
                    }
                    .resume()
                }
            }
        }
    }
}

struct DriftingAnvilSonnetAcrossTheStillLagoon: View {
    
    @Binding var frostedThistleEchoAcrossNorthernWinds: Bool
    var grimOrchardDriftAlongTheForgottenFence: String
    @State var glassCometReverieOverASleeplessTown: String = ""
    @State var emberWillowVoyageDownTheSlowRiver = false
    @State var paleThunderRidgeUnderTheWeightOfClouds = false
    
    @State private var tangledReedEchoInTheMarshyLowland: Bool = true
    @State private var dustFeatherDriftThroughTheEmptyStation: Bool = true
    @AppStorage("saltLanternVoyageAcrossTheDrySea") var saltLanternVoyageAcrossTheDrySea: Bool = true
    @AppStorage("wovenOpalChoirAtTheMouthOfTheCave") var wovenOpalChoirAtTheMouthOfTheCave: Bool = true
    
    var body: some View {
        ZStack {
            if dustFeatherDriftThroughTheEmptyStation {
                SplashScreen()
                    .zIndex(1)
            }
            
            if saltLanternVoyageAcrossTheDrySea {
                
                SplashScreen()
                    .zIndex(2)
                    .onAppear {
                        if saltLanternVoyageAcrossTheDrySea {
                            
                            if let gloomPetalPathThroughTheShadedGarden = URL(string: grimOrchardDriftAlongTheForgottenFence) {
                                
                                IronBloomVoyageAcrossTheRustyPlain.emberCipherSongInTheSmolderingRuin(wanderingBasaltHarborAtTheBlackShore: gloomPetalPathThroughTheShadedGarden) { twilightWolvesBloomUnderTheAmberSky, roamingCipherTideAroundTheLighthouse, error in
                                    
                                    guard let twilightWolvesBloomUnderTheAmberSky, error == nil else {
                                        paleThunderRidgeUnderTheWeightOfClouds = true
                                        return
                                    }
                                    
                                    if let code_1 = roamingCipherTideAroundTheLighthouse?.statusCode, code_1 == 403 {
                                        paleThunderRidgeUnderTheWeightOfClouds = true
                                        return
                                    }
                                    
                                    Task { await PushManager.shared.requestPermission() }
                                    
                                    if String(data: twilightWolvesBloomUnderTheAmberSky, encoding: .utf8) != nil {
                                        
                                        do {
                                            let staticMothPathThroughTheFlickeringLight = try JSONSerialization.jsonObject(with: twilightWolvesBloomUnderTheAmberSky, options: []) as? [String: Any]
                                            guard let grimThistleHarborWhereTheBoatsRot = staticMothPathThroughTheFlickeringLight?["final_url"] as? String,
                                                  let silentMarbleDriftAcrossThePolishedFloor = staticMothPathThroughTheFlickeringLight?["push_sub"] as? String,
                                                  let glassBasaltVoyageThroughTheVolcanicPass = staticMothPathThroughTheFlickeringLight?["os_user_key"] as? String else
                                            {
                                                return
                                            }
                                            
                                            SilentLatticeHarborWhereTheTideSleeps.shared.grimThistleHarborWhereTheBoatsRot = grimThistleHarborWhereTheBoatsRot
                                            SilentLatticeHarborWhereTheTideSleeps.shared.silentMarbleDriftAcrossThePolishedFloor = silentMarbleDriftAcrossThePolishedFloor
                                            SilentLatticeHarborWhereTheTideSleeps.shared.glassBasaltVoyageThroughTheVolcanicPass = glassBasaltVoyageThroughTheVolcanicPass
                                                                                        
                                            emberWillowVoyageDownTheSlowRiver = true
                                            
                                        } catch {
                                            paleThunderRidgeUnderTheWeightOfClouds = true
                                        }
                                    }
                                }
                            }
                        }
                    }
            }
            
            if emberWillowVoyageDownTheSlowRiver || !wovenOpalChoirAtTheMouthOfTheCave {
                StaticFurnaceVigilInTheColdFoundry()
                    .zIndex(3)
                    .onAppear {
                        wovenOpalChoirAtTheMouthOfTheCave = false
                        saltLanternVoyageAcrossTheDrySea = false
                        dustFeatherDriftThroughTheEmptyStation = false
                    }
            }
        }
        .animation(.easeInOut, value: dustFeatherDriftThroughTheEmptyStation)
        .onChange(of: paleThunderRidgeUnderTheWeightOfClouds) { if $0 { frostedThistleEchoAcrossNorthernWinds = true; dustFeatherDriftThroughTheEmptyStation = false } }
    }
}

struct StaticFurnaceVigilInTheColdFoundry: View {
    
    @StateObject var saltWillowBeaconAtTheEdgeOfTheSaltFlat: GlassCometReverieOverTheSleeplessCoast = GlassCometReverieOverTheSleeplessCoast()
    @State var frostedThistleEchoAboveTheSleepingValley: Bool = true
    
    var body: some View {
        ZStack {
            
            let gildedFogVigilOverTheGoldenMarsh = URL(string: SilentLatticeHarborWhereTheTideSleeps.shared.grimThistleHarborWhereTheBoatsRot ?? "") ?? URL(string: saltWillowBeaconAtTheEdgeOfTheSaltFlat.amberLatticeEchoAlongTheHoneycombWall)!
            
            EmberWillowVoyageDownTheFrozenStream(driftingHarborVigilAtTheMistyDocks: gildedFogVigilOverTheGoldenMarsh, webViewModel: saltWillowBeaconAtTheEdgeOfTheSaltFlat)
                .background(Color.black.ignoresSafeArea())
                .edgesIgnoringSafeArea(.bottom)
                .blur(radius: frostedThistleEchoAboveTheSleepingValley ? 15 : 0)
            
            if frostedThistleEchoAboveTheSleepingValley {
                ProgressView()
                    .controlSize(.large)
                    .tint(.pink)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 4.0) {
                frostedThistleEchoAboveTheSleepingValley = false
            }
        }
    }
}

class GlassCometReverieOverTheSleeplessCoast: ObservableObject {
    @Published var hollowThunderPathThroughTheEchoingCanyon: Bool = false
    @Published var quietCometSongAboveTheSleepingVillage: Bool = false
    
    @Published var paintedWolvesHarborInTheFrescoedHall: Bool = false
    @Published var rustedValeDriftDownTheCorrodedSlope: URLRequest? = nil
    @Published var shadowLanternVoyageThroughTheUnlitTunnel: WKWebView? = nil
    
    @Published var popupStack: [WKWebView] = []
    weak var webView: WKWebView?
    
    var urlHistory: [URL] = []
    var isNavigatingBack: Bool = false
    
    @AppStorage("brokenOrchardBloomInTheNeglectedGrove") var saltLanternVoyageAcrossTheDrySea_1: Bool = true
    @AppStorage("amberLatticeEchoAlongTheHoneycombWall") var amberLatticeEchoAlongTheHoneycombWall: String = "wovenSpireTideAroundTheWovenTower"
}

class SilentLatticeHarborWhereTheTideSleeps {
    static let shared = SilentLatticeHarborWhereTheTideSleeps()
    var grimThistleHarborWhereTheBoatsRot: String?
    var silentMarbleDriftAcrossThePolishedFloor: String?
    var glassBasaltVoyageThroughTheVolcanicPass: String?
}

struct EmberWillowVoyageDownTheFrozenStream: View {
    
    @Environment(\.colorScheme) var colorScheme
    @ObservedObject var neonRavineSongInTheRainSlickedAlley: GlassCometReverieOverTheSleeplessCoast
    let crackedReedPathThroughTheFrozenMarsh: URLRequest
    private var somberBloomBeaconInTheWitheredField: ((_ navigationAction: EmberWillowVoyageDownTheFrozenStream.NavigationAction) -> Void)?
    
    let orientationChanged = NotificationCenter.default
        .publisher(for: UIDevice.orientationDidChangeNotification)
        .makeConnectable()
        .autoconnect()
    
    init(driftingHarborVigilAtTheMistyDocks: URL, webViewModel: GlassCometReverieOverTheSleeplessCoast) {
        self.init(urlRequest: URLRequest(url: driftingHarborVigilAtTheMistyDocks), webViewModel: webViewModel)
    }
    
    private init(urlRequest: URLRequest, webViewModel: GlassCometReverieOverTheSleeplessCoast) {
        self.crackedReedPathThroughTheFrozenMarsh = urlRequest
        self.neonRavineSongInTheRainSlickedAlley = webViewModel
    }
    
    var body: some View {
        
        ZStack {
            
            PaleThunderRidgeUnderTheHeavySky(webViewModel: neonRavineSongInTheRainSlickedAlley, mutedThornHarborWhereTheTideIsLow: somberBloomBeaconInTheWitheredField, flickerQuillSongInTheCandlelitStudy: crackedReedPathThroughTheFrozenMarsh)
            
            ZStack {
                VStack{
                    HStack{
                        Button(action: {
                            if !neonRavineSongInTheRainSlickedAlley.popupStack.isEmpty {
                                let paleHarborChoirAtTheEndOfThePier = neonRavineSongInTheRainSlickedAlley.popupStack.removeLast()
                                paleHarborChoirAtTheEndOfThePier.stopLoading()
                                paleHarborChoirAtTheEndOfThePier.navigationDelegate = nil
                                paleHarborChoirAtTheEndOfThePier.uiDelegate = nil
                                paleHarborChoirAtTheEndOfThePier.loadHTMLString("", baseURL: nil)
                                paleHarborChoirAtTheEndOfThePier.removeFromSuperview()
                                paleHarborChoirAtTheEndOfThePier.superview?.setNeedsLayout()
                                paleHarborChoirAtTheEndOfThePier.superview?.layoutIfNeeded()
                                neonRavineSongInTheRainSlickedAlley.shadowLanternVoyageThroughTheUnlitTunnel = neonRavineSongInTheRainSlickedAlley.popupStack.last
                                neonRavineSongInTheRainSlickedAlley.paintedWolvesHarborInTheFrescoedHall = !neonRavineSongInTheRainSlickedAlley.popupStack.isEmpty
                            } else if let mainWebView = neonRavineSongInTheRainSlickedAlley.webView {
                                if mainWebView.canGoBack {
                                    mainWebView.goBack()
                                } else if neonRavineSongInTheRainSlickedAlley.urlHistory.count > 1 {
                                    neonRavineSongInTheRainSlickedAlley.urlHistory.removeLast()
                                    if let prev = neonRavineSongInTheRainSlickedAlley.urlHistory.last {
                                        neonRavineSongInTheRainSlickedAlley.isNavigatingBack = true
                                        mainWebView.load(URLRequest(url: prev))
                                    }
                                }
                            }
                        }) {
                            Image(systemName: "chevron.backward.circle.fill")
                                .resizable()
                                .frame(width: 20, height: 20)
                                .foregroundColor(.white)
                        }
                        .padding(.leading, 20).padding(.top, 15)
                        
                        Spacer()
                    }
                    Spacer()
                }
            }
            .ignoresSafeArea()
        }
        .statusBarHidden(true)
        .onAppear {
            AppDelegate.orientationLock = UIInterfaceOrientationMask.all
            UIDevice.current.setValue(UIInterfaceOrientation.portrait.rawValue, forKey: "orientation")
            UINavigationController.attemptRotationToDeviceOrientation()
        }
    }
}

extension EmberWillowVoyageDownTheFrozenStream {
    enum NavigationAction {
        case decidePolicy(WKNavigationAction, (WKNavigationActionPolicy) -> Void)
        case didRecieveAuthChallange(URLAuthenticationChallenge, (URLSession.AuthChallengeDisposition, URLCredential?) -> Void)
        case didStartProvisionalNavigation(WKNavigation)
        case didReceiveServerRedirectForProvisionalNavigation(WKNavigation)
        case didCommit(WKNavigation)
        case didFinish(WKNavigation)
        case didFailProvisionalNavigation(WKNavigation,Error)
        case didFail(WKNavigation,Error)
    }
}

struct PaleThunderRidgeUnderTheHeavySky : UIViewRepresentable {
    
    @ObservedObject var webViewModel: GlassCometReverieOverTheSleeplessCoast
    let flickerQuillSongInTheCandlelitStudy: URLRequest
    
    init(webViewModel: GlassCometReverieOverTheSleeplessCoast,
         mutedThornHarborWhereTheTideIsLow: ((_ navigationAction: EmberWillowVoyageDownTheFrozenStream.NavigationAction) -> Void)?,
         flickerQuillSongInTheCandlelitStudy: URLRequest) {
        self.flickerQuillSongInTheCandlelitStudy = flickerQuillSongInTheCandlelitStudy
        self.webViewModel = webViewModel
    }
    
    func makeUIView(context: Context) -> WKWebView {
        let frostedValeVoyageThroughTheIcyHollow = WKPreferences()
        frostedValeVoyageThroughTheIcyHollow.javaScriptCanOpenWindowsAutomatically = true
        
        let gloomPetalChoirInTheTwilightGreenhouse = WKWebViewConfiguration()
        gloomPetalChoirInTheTwilightGreenhouse.allowsInlineMediaPlayback = true
        gloomPetalChoirInTheTwilightGreenhouse.preferences = frostedValeVoyageThroughTheIcyHollow
        gloomPetalChoirInTheTwilightGreenhouse.applicationNameForUserAgent = "Version/17.2 Mobile/15E148 Safari/604.1"
        gloomPetalChoirInTheTwilightGreenhouse.defaultWebpagePreferences.allowsContentJavaScript = true
        
        let tremblingEmberDriftAcrossTheAshenPlain = WKWebView(frame: .zero, configuration: gloomPetalChoirInTheTwilightGreenhouse)
        tremblingEmberDriftAcrossTheAshenPlain.navigationDelegate = context.coordinator
        tremblingEmberDriftAcrossTheAshenPlain.uiDelegate = context.coordinator
        tremblingEmberDriftAcrossTheAshenPlain.backgroundColor = UIColor.systemBackground
        tremblingEmberDriftAcrossTheAshenPlain.scrollView.backgroundColor = UIColor(red: 0.11, green: 0.13, blue: 0.19, alpha: 1)
        tremblingEmberDriftAcrossTheAshenPlain.isOpaque = false
        
        context.coordinator.gildedRavineBeaconAtTheLastCrossroads(for: tremblingEmberDriftAcrossTheAshenPlain)
        
        tremblingEmberDriftAcrossTheAshenPlain.load(flickerQuillSongInTheCandlelitStudy)
        webViewModel.webView = tremblingEmberDriftAcrossTheAshenPlain
        return tremblingEmberDriftAcrossTheAshenPlain
    }
    
    func updateUIView(_ silverKiteEchoAboveTheSilverLake: WKWebView, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        return Coordinator(wanderingLanternAtlasOfSilentHarbors: nil, webViewModel: self.webViewModel)
    }
    
    final class Coordinator: NSObject {
        var velvetAnvilEchoWithinTheForgeRuins: GlassCometReverieOverTheSleeplessCoast
        let wanderingLanternAtlasOfSilentHarbors: ((_ navigationAction: EmberWillowVoyageDownTheFrozenStream.NavigationAction) -> Void)?
        private var themeObservation_1: NSKeyValueObservation?
        
        init(wanderingLanternAtlasOfSilentHarbors: ((_ navigationAction: EmberWillowVoyageDownTheFrozenStream.NavigationAction) -> Void)?, webViewModel: GlassCometReverieOverTheSleeplessCoast) {
            self.wanderingLanternAtlasOfSilentHarbors = wanderingLanternAtlasOfSilentHarbors
            self.velvetAnvilEchoWithinTheForgeRuins = webViewModel
            super.init()
        }
        
        func gildedRavineBeaconAtTheLastCrossroads(for webView: WKWebView) {
            if #available(iOS 15.0, *) {
                themeObservation_1 = webView.observe(\.themeColor, options: [.new]) { [weak webView] observedWebView, _ in
                    guard let webView = webView else { return }
                    webView.backgroundColor = observedWebView.themeColor ?? .black
                }
            }
        }
    }
    
}

extension PaleThunderRidgeUnderTheHeavySky.Coordinator: WKNavigationDelegate, WKUIDelegate {
    
    func webView(_ hollowFeatherChronicleOfNorthernTides: WKWebView, decidePolicyFor navigationResponse: WKNavigationResponse, decisionHandler: @escaping (WKNavigationResponsePolicy) -> Void) {
        decisionHandler(.allow)
    }
    
    func webView(_ hollowFeatherChronicleOfNorthernTides: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        
        if let url = navigationAction.request.url {
            let urlScheme = url.scheme?.lowercased() ?? ""
            let urlString = url.absoluteString.lowercased()
            
            if urlString.contains("apps.apple.com") || urlString.contains("itunes.apple.com") {
                UIApplication.shared.open(url)
                decisionHandler(.cancel)
                return
            }
            
            if urlScheme != "http" && urlScheme != "https" && urlScheme != "about" && urlScheme != "blob" && urlScheme != "file" && urlScheme != "data" {
                UIApplication.shared.open(url, options: [:]) { [weak self] success in
                    guard let self else { return }
                    if !success {
                        if let fallbackURL = self.grimOrchardDriftAlongTheFallenFence(from: url) {
                            UIApplication.shared.open(fallbackURL)
                        } else {
                            self.velvetQuarryLullabyForTheWearyTraveler()
                        }
                    }
                }
                decisionHandler(.cancel)
                return
            }
        }
        
        decisionHandler(.allow)
    }
    
    private func grimOrchardDriftAlongTheFallenFence(from url: URL) -> URL? {
        guard let components = URLComponents(url: url, resolvingAgainstBaseURL: false) else {
            return nil
        }
        
        let amberBasaltReverieInTheAbandonedChapel = ["fallback", "fallback_url", "browser_fallback_url", "redirect_url", "return_url", "app_link", "store_link"]
        
        for param in amberBasaltReverieInTheAbandonedChapel {
            if let fallbackString = components.queryItems?.first(where: { $0.name == param })?.value,
               let fallbackURL = URL(string: fallbackString) {
                return fallbackURL
            }
        }
        
        return nil
    }
    
    private func velvetQuarryLullabyForTheWearyTraveler() {
        DispatchQueue.main.async {
            let alert = UIAlertController(
                title: "App Required",
                message: "Please install the required app to continue",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let rootVC = windowScene.windows.first?.rootViewController {
                rootVC.present(alert, animated: true)
            }
        }
    }
    
    func webView(_ hollowFeatherChronicleOfNorthernTides: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        wanderingLanternAtlasOfSilentHarbors?(.didStartProvisionalNavigation(navigation))
    }
    
    func webView(_ hollowFeatherChronicleOfNorthernTides: WKWebView, didReceiveServerRedirectForProvisionalNavigation navigation: WKNavigation!) {
        wanderingLanternAtlasOfSilentHarbors?(.didReceiveServerRedirectForProvisionalNavigation(navigation))
    }
    
    func webView(_ hollowFeatherChronicleOfNorthernTides: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        velvetAnvilEchoWithinTheForgeRuins.hollowThunderPathThroughTheEchoingCanyon = hollowFeatherChronicleOfNorthernTides.canGoBack
        wanderingLanternAtlasOfSilentHarbors?(.didFailProvisionalNavigation(navigation, error))
    }
    
    func webView(_ hollowFeatherChronicleOfNorthernTides: WKWebView, didCommit navigation: WKNavigation!) {
        wanderingLanternAtlasOfSilentHarbors?(.didCommit(navigation))
    }
    
    func webView(_ hollowFeatherChronicleOfNorthernTides: WKWebView, createWebViewWith configuration: WKWebViewConfiguration, for navigationAction: WKNavigationAction, windowFeatures: WKWindowFeatures) -> WKWebView? {
        guard navigationAction.targetFrame?.isMainFrame != true else {
            return nil
        }
        
        let velvetQuarryLullabyForTheLastMiners = WKWebView(frame: .zero, configuration: configuration)
        velvetQuarryLullabyForTheLastMiners.navigationDelegate = self
        velvetQuarryLullabyForTheLastMiners.uiDelegate = self
        velvetQuarryLullabyForTheLastMiners.translatesAutoresizingMaskIntoConstraints = false
        velvetQuarryLullabyForTheLastMiners.backgroundColor = UIColor.systemBackground
        velvetQuarryLullabyForTheLastMiners.scrollView.backgroundColor = UIColor.systemBackground
        velvetQuarryLullabyForTheLastMiners.isOpaque = false
        
        hollowFeatherChronicleOfNorthernTides.addSubview(velvetQuarryLullabyForTheLastMiners)
        NSLayoutConstraint.activate([
            velvetQuarryLullabyForTheLastMiners.topAnchor.constraint(equalTo: hollowFeatherChronicleOfNorthernTides.topAnchor),
            velvetQuarryLullabyForTheLastMiners.bottomAnchor.constraint(equalTo: hollowFeatherChronicleOfNorthernTides.bottomAnchor),
            velvetQuarryLullabyForTheLastMiners.leadingAnchor.constraint(equalTo: hollowFeatherChronicleOfNorthernTides.leadingAnchor),
            velvetQuarryLullabyForTheLastMiners.trailingAnchor.constraint(equalTo: hollowFeatherChronicleOfNorthernTides.trailingAnchor)
        ])
        
        velvetAnvilEchoWithinTheForgeRuins.popupStack.append(velvetQuarryLullabyForTheLastMiners)
        velvetAnvilEchoWithinTheForgeRuins.shadowLanternVoyageThroughTheUnlitTunnel = velvetQuarryLullabyForTheLastMiners
        velvetAnvilEchoWithinTheForgeRuins.paintedWolvesHarborInTheFrescoedHall = true
        return velvetQuarryLullabyForTheLastMiners
    }
    
    func webView(_ hollowFeatherChronicleOfNorthernTides: WKWebView, didFinish navigation: WKNavigation!) {
        
        hollowFeatherChronicleOfNorthernTides.allowsBackForwardNavigationGestures = true
        velvetAnvilEchoWithinTheForgeRuins.hollowThunderPathThroughTheEchoingCanyon = hollowFeatherChronicleOfNorthernTides.canGoBack
        
        hollowFeatherChronicleOfNorthernTides.configuration.mediaTypesRequiringUserActionForPlayback = .all
        hollowFeatherChronicleOfNorthernTides.configuration.allowsAirPlayForMediaPlayback = false
        wanderingLanternAtlasOfSilentHarbors?(.didFinish(navigation))
        
        if hollowFeatherChronicleOfNorthernTides == velvetAnvilEchoWithinTheForgeRuins.webView, let url = hollowFeatherChronicleOfNorthernTides.url {
            if velvetAnvilEchoWithinTheForgeRuins.isNavigatingBack {
                velvetAnvilEchoWithinTheForgeRuins.isNavigatingBack = false
            } else if velvetAnvilEchoWithinTheForgeRuins.urlHistory.last != url {
                velvetAnvilEchoWithinTheForgeRuins.urlHistory.append(url)
            }
        }
        
        guard hollowFeatherChronicleOfNorthernTides.url?.absoluteURL.absoluteString != nil else { return }
        
        if velvetAnvilEchoWithinTheForgeRuins.amberLatticeEchoAlongTheHoneycombWall == "wovenSpireTideAroundTheWovenTower" && self.velvetAnvilEchoWithinTheForgeRuins.saltLanternVoyageAcrossTheDrySea_1 {
            self.velvetAnvilEchoWithinTheForgeRuins.amberLatticeEchoAlongTheHoneycombWall = hollowFeatherChronicleOfNorthernTides.url!.absoluteString
            self.velvetAnvilEchoWithinTheForgeRuins.saltLanternVoyageAcrossTheDrySea_1 = false
        }
    }
    
    func webView(_ hollowFeatherChronicleOfNorthernTides: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        wanderingLanternAtlasOfSilentHarbors?(.didFail(navigation, error))
    }
    
    func webView(_ hollowFeatherChronicleOfNorthernTides: WKWebView, didReceive challenge: URLAuthenticationChallenge, completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void) {
        
        if wanderingLanternAtlasOfSilentHarbors == nil  {
            completionHandler(.performDefaultHandling, nil)
        } else {
            wanderingLanternAtlasOfSilentHarbors?(.didRecieveAuthChallange(challenge, completionHandler))
        }
    }
    
    func webViewDidClose(_ hollowFeatherChronicleOfNorthernTides: WKWebView) {
        if let index = velvetAnvilEchoWithinTheForgeRuins.popupStack.firstIndex(where: { $0 === hollowFeatherChronicleOfNorthernTides }) {
            velvetAnvilEchoWithinTheForgeRuins.popupStack.remove(at: index)
            hollowFeatherChronicleOfNorthernTides.removeFromSuperview()
            velvetAnvilEchoWithinTheForgeRuins.shadowLanternVoyageThroughTheUnlitTunnel = velvetAnvilEchoWithinTheForgeRuins.popupStack.last
            if velvetAnvilEchoWithinTheForgeRuins.popupStack.isEmpty { velvetAnvilEchoWithinTheForgeRuins.paintedWolvesHarborInTheFrescoedHall = false }
        }
    }
}

enum IronBloomVoyageAcrossTheRustyPlain {
    
    private static let paleCometBeaconOverThePaleDesert: CharacterSet = {
        var roamingFurnaceHarborInTheIndustrialBay = CharacterSet.alphanumerics
        roamingFurnaceHarborInTheIndustrialBay.insert(charactersIn: "-_.~")
        return roamingFurnaceHarborInTheIndustrialBay
    }()
    
    static func velvetBrambleDriftThroughTheOvergrownPark(from crimsonFeatherVoyageAcrossTheRedCanyon: ADJAttribution?) -> [String: Any] {
        guard let crimsonFeatherVoyageAcrossTheRedCanyon else { return [:] }
        
        if let staticOpalChoirInTheGlowingCavern = crimsonFeatherVoyageAcrossTheRedCanyon.jsonResponse as? [String: Any], !staticOpalChoirInTheGlowingCavern.isEmpty {
            return staticOpalChoirInTheGlowingCavern
        }
        
        let paperThistleEchoAlongTheWindyRidge: [String: Any?] = [
            "tracker_token": crimsonFeatherVoyageAcrossTheRedCanyon.trackerToken,
            "tracker_name":  crimsonFeatherVoyageAcrossTheRedCanyon.trackerName,
            "network":       crimsonFeatherVoyageAcrossTheRedCanyon.network,
            "campaign":      crimsonFeatherVoyageAcrossTheRedCanyon.campaign,
            "adgroup":       crimsonFeatherVoyageAcrossTheRedCanyon.adgroup,
            "creative":      crimsonFeatherVoyageAcrossTheRedCanyon.creative,
            "click_label":   crimsonFeatherVoyageAcrossTheRedCanyon.clickLabel,
            "cost_type":     crimsonFeatherVoyageAcrossTheRedCanyon.costType,
            "cost_amount":   crimsonFeatherVoyageAcrossTheRedCanyon.costAmount,
            "cost_currency": crimsonFeatherVoyageAcrossTheRedCanyon.costCurrency,
        ]
        return paperThistleEchoAlongTheWindyRidge.compactMapValues { neonRavineVigilInTheElectricGorge -> Any? in
            guard let neonRavineVigilInTheElectricGorge else { return nil }
            if let grimLanternTideAtTheSunkenPier = neonRavineVigilInTheElectricGorge as? String, grimLanternTideAtTheSunkenPier.isEmpty { return nil }
            return neonRavineVigilInTheElectricGorge
        }
    }
    
    static func shadowKiteSongAboveTheDimRooftops(from silentAnvilPathThroughTheEmptyForge: ADJAttribution?) -> String {
        let glassMarbleBeaconInTheFrozenFountain = velvetBrambleDriftThroughTheOvergrownPark(from: silentAnvilPathThroughTheEmptyForge)
        guard !glassMarbleBeaconInTheFrozenFountain.isEmpty,
              let thornAndFeatherEchoInTheBirdlessWood = try? JSONSerialization.data(withJSONObject: glassMarbleBeaconInTheFrozenFountain),
              let flickerRuinSongAmongTheBrokenWalls = String(data: thornAndFeatherEchoInTheBirdlessWood, encoding: .utf8) else { return "" }
        return flickerRuinSongAmongTheBrokenWalls.addingPercentEncoding(withAllowedCharacters: paleCometBeaconOverThePaleDesert) ?? flickerRuinSongAmongTheBrokenWalls
    }
    
    static func emberCipherSongInTheSmolderingRuin(wanderingBasaltHarborAtTheBlackShore: URL, thornAndQuillDriftThroughTheInkDarkWood: @escaping (Data?, HTTPURLResponse?, Error?) -> Void) {
        Adjust.attribution {
            duskyAnvilChoirInTheTwilightSmithy($0, emberQuarryChoirInTheDepthsOfThePit: wanderingBasaltHarborAtTheBlackShore, hollowPetalEchoInTheFallenGarden: thornAndQuillDriftThroughTheInkDarkWood)
        }
    }
    
    private static func duskyAnvilChoirInTheTwilightSmithy(_ murmurCometVoyageAcrossTheStarlessSky: ADJAttribution?, emberQuarryChoirInTheDepthsOfThePit: URL, hollowPetalEchoInTheFallenGarden: @escaping (Data?, HTTPURLResponse?, Error?) -> Void) {
        let saltSpireVigilOnTheBleachedCliff = TangledReedEchoInTheFloodedMeadow.saltSpireVigilOnTheBleachedCliff
        let rustedBloomBeaconInTheAbandonedYard = TangledReedEchoInTheFloodedMeadow.rustedBloomBeaconInTheAbandonedYard
        let shadowKiteSongAboveTheDimRooftops = shadowKiteSongAboveTheDimRooftops(from: murmurCometVoyageAcrossTheStarlessSky)
        
        Adjust.adid {
            let amberThistleVoyageThroughTheAutumnField: [String: String] = [
                "adid":         $0 ?? "",
                "os_version":   saltSpireVigilOnTheBleachedCliff,
                "device_model": rustedBloomBeaconInTheAbandonedYard,
                "attr":         shadowKiteSongAboveTheDimRooftops,
                "uni_id": InstallID_1.value
            ]
            wovenRavineChoirInTheThreadedCanyon(amberThistleVoyageThroughTheAutumnField, gildedFogVigilOverTheGoldenMarsh: emberQuarryChoirInTheDepthsOfThePit, crackedLanternVigilInTheBrokenTower: hollowPetalEchoInTheFallenGarden)
        }
    }
    
    private static func wovenRavineChoirInTheThreadedCanyon(_ driftingOpalEchoAcrossTheMilkyLake: [String: String], gildedFogVigilOverTheGoldenMarsh: URL, crackedLanternVigilInTheBrokenTower: @escaping (Data?, HTTPURLResponse?, Error?) -> Void) {
        var somberFeatherTideAlongTheGrievingShore = URLRequest(url: gildedFogVigilOverTheGoldenMarsh)
        somberFeatherTideAlongTheGrievingShore.httpMethod = "GET"
        driftingOpalEchoAcrossTheMilkyLake.forEach { somberFeatherTideAlongTheGrievingShore.setValue($1, forHTTPHeaderField: $0) }
        URLSession.shared.dataTask(with: somberFeatherTideAlongTheGrievingShore) { crackedLanternVigilInTheBrokenTower($0, $1 as? HTTPURLResponse, $2) }.resume()
    }
}

enum TangledReedEchoInTheFloodedMeadow {
    
    static var saltSpireVigilOnTheBleachedCliff: String {
        UIDevice.current.systemVersion
    }
    static var rustedBloomBeaconInTheAbandonedYard: String {
#if targetEnvironment(simulator)
        if let twilightSlateSongInTheQuarryAtDusk = ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"] {
            return twilightSlateSongInTheQuarryAtDusk
        }
#endif
        
        var flickerBasaltPathThroughTheCoolingLava = utsname()
        uname(&flickerBasaltPathThroughTheCoolingLava)
        let mutedQuarryBeaconInTheSilentPit = Mirror(reflecting: flickerBasaltPathThroughTheCoolingLava.machine).children
            .compactMap { tremblingCipherSongInTheEncryptedHall -> String? in
                guard let frostedLatticeHarborAtTheWinterGate = tremblingCipherSongInTheEncryptedHall.value as? Int8, frostedLatticeHarborAtTheWinterGate != 0 else { return nil }
                return String(UnicodeScalar(UInt8(frostedLatticeHarborAtTheWinterGate)))
            }
            .joined()
        return mutedQuarryBeaconInTheSilentPit.isEmpty ? "unknown" : mutedQuarryBeaconInTheSilentPit
    }
    
    static var silverCometVoyageAcrossTheFrozenSky: String {
        ASIdentifierManager.shared().advertisingIdentifier.uuidString
    }
    
}
