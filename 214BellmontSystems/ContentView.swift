import SwiftUI

struct ContentView: View {
    @StateObject private var store = AppDataStore()
    @StateObject private var achievementManager = AchievementManager()
    
    var body: some View {
        ZStaсk {
            if store.hasSeenOnboarding {
                FlowHubView()
                    .environmentObject(store)
                    .environmentObject(achievementManager)
                    .preferredColorScheme(.dark)
                    .onReceive(NotificationCenter.default.publisher(for: .dataReset)) { _ in
                        achievementManager.resetBanners()
                    }
                
            } else {
                OnboardingView()
                    .environmentObject(store)
                    .environmentObject(achievementManager)
                    .preferredColorScheme(.dark)
                    .onReceive(NotificationCenter.default.publisher(for: .dataReset)) { _ in
                        achievementManager.resetBanners()
                    }
                
            }
        }
    }
}

struct SplashScreen: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var appeared = false
    @State private var ringRotation: Double = -90

    var body: some View {
        ZStack {
            AppBackgroundView()

            VStack(spacing: 0) {
                Spacer()

                brandMark
                    .padding(.bottom, 28)

                VStack(spacing: 8) {
                    Text("Weekly Flow")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(Color("AppTextPrimary"))
                    Text("Plan with energy. Execute one outcome.")
                        .font(.body)
                        .foregroundStyle(Color("AppTextSecondary"))
                        .multilineTextAlignment(.center)
                }

                Spacer()

                loadingIndicator
                    .padding(.bottom, 36)
            }
            .padding(.horizontal, 32)
            .opacity(appeared || reduceMotion ? 1 : 0)
            .offset(y: appeared || reduceMotion ? 0 : 10)
        }
        .preferredColorScheme(.dark)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Weekly Flow")
        .accessibilityValue("Loading")
        .onAppear(perform: startMotion)
    }

    private var brandMark: some View {
        ZStack {
            Circle()
                .stroke(Color("AppTextPrimary").opacity(0.12), lineWidth: 3)
                .frame(width: 148, height: 148)

            Circle()
                .trim(from: 0, to: 0.26)
                .stroke(
                    AppGradients.progress,
                    style: StrokeStyle(lineWidth: 3, lineCap: .round)
                )
                .frame(width: 148, height: 148)
                .rotationEffect(.degrees(ringRotation))

            Image("BrandMark")
                .resizable()
                .scaledToFill()
                .frame(width: 108, height: 108)
                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .stroke(Color("AppTextPrimary").opacity(0.12), lineWidth: 1)
                )
        }
        .shadow(color: Color("AppPrimary").opacity(0.22), radius: 16, y: 8)
    }

    private var loadingIndicator: some View {
        VStack(spacing: 12) {
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color("AppBackground").opacity(0.55))
                    .frame(width: 132, height: 6)
                Capsule()
                    .fill(AppGradients.progress)
                    .frame(width: reduceMotion ? 56 : (appeared ? 88 : 36), height: 6)
            }

            Text("Loading")
                .font(.caption.weight(.semibold))
                .foregroundStyle(Color("AppTextSecondary"))
        }
    }

    private func startMotion() {
        guard !reduceMotion else {
            appeared = true
            return
        }

        withAnimation(.easeOut(duration: 0.45)) {
            appeared = true
        }
        withAnimation(.linear(duration: 1.15).repeatForever(autoreverses: false)) {
            ringRotation = 270
        }
    }
}
 
#Preview("Splash") {
    SplashScreen()
}
