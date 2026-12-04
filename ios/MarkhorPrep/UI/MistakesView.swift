import SwiftUI

struct MistakeGroup: Identifiable {
    let subject: String
    let chapter: String
    let ids: [String]
    var id: String { subject + "|" + chapter }
}

/// The Mistakes tab: questions answered wrong and not yet put right, a row per chapter. A row starts a practice set
/// of just those; the button retries the lot.
struct MistakesView: View {
    @Environment(AppModel.self) private var model
    @State private var list: [Mistake]?
    @State private var error: String?
    @State private var note: String?
    @State private var busy: String?

    private var groups: [MistakeGroup] {
        let g = Dictionary(grouping: list ?? []) { m in m.q.subject + "|" + ((m.q.chapter ?? "").isEmpty ? m.q.subject : m.q.chapter!) }
        return g.map { k, v in
            let parts = k.split(separator: "|", maxSplits: 1).map(String.init)
            return MistakeGroup(subject: parts[0], chapter: parts.count > 1 ? parts[1] : parts[0], ids: v.map(\.q.id))
        }
        .sorted { $0.ids.count > $1.ids.count }
    }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            ScrollView {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Mistakes").font(Fonts.font(32, .extrabold, relativeTo: .largeTitle)).tracking(-1.1).foregroundStyle(Theme.ink)
                    if let list {
                        if list.isEmpty {
                            EmptyState(title: "No mistakes to retry", text: "Questions you get wrong show here until you get them right.")
                        } else {
                            Text("\(list.count) question\(list.count == 1 ? "" : "s") to try again").font(Fonts.body).foregroundStyle(Theme.muted).padding(.bottom, 8)
                            if let note { Note(note, .bad).padding(.bottom, 8) }
                            let gs = groups
                            ForEach(Array(gs.enumerated()), id: \.element.id) { i, g in
                                Button { practice(g.id, g.ids, g.chapter) } label: {
                                    HStack(spacing: 14) {
                                        SubjectTile(subject: g.subject, size: 40)
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(g.chapter).font(Fonts.font(16, .semibold)).foregroundStyle(Theme.ink).multilineTextAlignment(.leading)
                                            Text("\(g.subject) · \(g.ids.count) question\(g.ids.count == 1 ? "" : "s")").font(Fonts.font(13, .regular)).foregroundStyle(Theme.muted)
                                        }
                                        Spacer()
                                        if busy == g.id { ProgressView() } else { Icon(glyph: .chevron, size: 18, weight: 2.2).foregroundStyle(Theme.faint) }
                                    }
                                    .frame(minHeight: 68)
                                    .overlay(alignment: .bottom) { if i < gs.count - 1 { Rectangle().fill(Theme.line).frame(height: 1) } }
                                    .contentShape(Rectangle())
                                }
                                .buttonStyle(Pressable())
                                .disabled(busy != nil)
                                .accessibilityHint("Practice these")
                            }
                        }
                    } else if let error {
                        ErrorState(message: error) { Task { await load() } }
                    } else {
                        Loading().frame(height: 240)
                    }
                }
                .padding(.horizontal, 20).padding(.top, 8).padding(.bottom, 96)
            }
            if let list, !list.isEmpty {
                Button { practice("all", list.map(\.q.id), "Mistakes") } label: {
                    HStack(spacing: 10) {
                        if busy == "all" { ProgressView().tint(.white) } else { Icon(glyph: .retry, size: 20, weight: 2.2) }
                        Text("Retry all \(list.count)").font(Fonts.button)
                    }
                    .foregroundStyle(.white).padding(.horizontal, 22).frame(height: 56)
                    .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(Theme.blue))
                    .shadow(color: Theme.blue.opacity(0.4), radius: 10, y: 6)
                }
                .buttonStyle(Pressable()).disabled(busy != nil)
                .padding(20)
            }
        }
        .background(Theme.bg)
        .toolbar(.hidden, for: .navigationBar)
        .refreshable { await load() }
        .task { await load() }
        .onChange(of: model.openTest) { _, now in if now == nil { Task { await load() } } }
    }

    private func load() async {
        do { list = try await model.api.mistakes(); error = nil } catch { if list == nil { self.error = error.localizedDescription } }
    }

    private func practice(_ key: String, _ ids: [String], _ title: String) {
        busy = key; note = nil
        let r = StartRequest(kind: "practice", tutor: true, timed: false, count: min(100, ids.count), ids: Array(ids.prefix(100)), title: title)
        Task { note = await startTest(model, r)?.message; busy = nil }
    }
}
