import SwiftUI

@main
struct MarkhorPrepApp: App {
    @State private var model = AppModel()
    @Environment(\.scenePhase) private var phase

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(model)
                .tint(Theme.blue)
                .onOpenURL { _ = GoogleAuth.handle($0) }
                .onChange(of: phase) { _, now in
                    if now == .active { Task { await model.checkIn() } }
                }
        }
    }
}

struct RootView: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        ZStack {
            Theme.bg.ignoresSafeArea()
            switch model.stage {
            case .splash: SplashView()
            case .signedOut: SignInView()
            case .gate: GateView()
            case .deviceLimit: DeviceLimitView()
            case .locked(let label): LockedView(activeLabel: label)
            case .update: UpdateView()
            case .main: MainTabs()
            }
        }
        .transaction { $0.animation = nil } // page changes are instant: no fades
        .task { if model.stage == .splash { await model.start() } }
    }
}

struct SplashView: View {
    @Environment(AppModel.self) private var model
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Image("Logo").resizable().scaledToFit().frame(height: 72).foregroundStyle(Theme.blue)
            if let e = model.startError {
                Text(e).font(Fonts.body).foregroundStyle(Theme.ink).multilineTextAlignment(.center)
                MainButton("Try again", filled: false, height: 48) { Task { await model.start() } }.frame(maxWidth: 220)
            } else {
                ProgressView().tint(Theme.blue)
            }
            Spacer()
        }
        .padding(24)
    }
}

struct UpdateView: View {
    var body: some View {
        VStack(spacing: 14) {
            Image("Logo").resizable().scaledToFit().frame(height: 56).foregroundStyle(Theme.blue)
            Text("Time to update").font(Fonts.title).foregroundStyle(Theme.ink)
            Text("This version of Markhor Prep is too old. Update it from the App Store to carry on.").font(Fonts.body).foregroundStyle(Theme.muted).multilineTextAlignment(.center)
        }
        .padding(24)
    }
}
