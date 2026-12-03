import SwiftUI

enum Tab: String, CaseIterable {
    case home = "Home", practice = "Practice", mocks = "Mocks", mistakes = "Mistakes"
    var glyph: Glyph {
        switch self {
        case .home: .home
        case .practice: .practice
        case .mocks: .mocks
        case .mistakes: .retry
        }
    }
}

/// Four tabs. Progress and the account open from Home; a test opens over everything.
struct MainTabs: View {
    @Environment(AppModel.self) private var model
    @State private var tab: Tab = .home
    @State private var practiceBank: String?

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                switch tab {
                case .home: NavigationStack { HomeView(onPractice: { practiceBank = $0; tab = .practice }) }
                case .practice: NavigationStack { PracticeView(initialBank: practiceBank) }
                case .mocks: NavigationStack { MocksView() }
                case .mistakes: NavigationStack { MistakesView() }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            TabBar(tab: $tab)
        }
        .background(Theme.bg)
        .fullScreenCover(item: Binding(get: { model.openTest.map(Open.init) }, set: { model.openTest = $0?.id })) { o in
            PlayerView(id: o.id).environment(model)
        }
        .sheet(item: Binding(get: { model.openReview.map(Open.init) }, set: { model.openReview = $0?.id })) { o in
            NavigationStack { ReviewView(id: o.id) }.environment(model)
        }
        .transaction { $0.animation = nil }
    }
}

struct Open: Identifiable { let id: String }

struct TabBar: View {
    @Binding var tab: Tab
    var body: some View {
        HStack(spacing: 0) {
            ForEach(Tab.allCases, id: \.self) { t in
                Button { tab = t } label: {
                    VStack(spacing: 4) {
                        Icon(glyph: t.glyph, size: 25)
                        Text(t.rawValue).font(Fonts.font(11, .semibold, relativeTo: .caption2))
                    }
                    .frame(maxWidth: .infinity, minHeight: 50)
                    .foregroundStyle(tab == t ? Theme.blue : Theme.muted)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(tab == t ? [.isSelected, .isButton] : .isButton)
            }
        }
        .padding(.top, 8)
        .background(Theme.card.ignoresSafeArea(edges: .bottom))
        .overlay(alignment: .top) { Rectangle().fill(Theme.line).frame(height: 1) }
    }
}

/// Starts a test on the server and opens it. Shared by Practice, Mocks and Mistakes.
@MainActor
func startTest(_ model: AppModel, _ r: StartRequest) async -> APIError? {
    do {
        let s = try await model.api.start(r)
        model.openTest = s.id
        return nil
    } catch let e as APIError {
        if e.code == "open_test", let id = e.attempt { model.openTest = id; return nil }
        return e
    } catch { return APIError.offline }
}
