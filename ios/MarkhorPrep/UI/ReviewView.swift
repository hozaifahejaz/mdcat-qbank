import SwiftUI

/// A finished test: the score, then every question with its answer and explanation.
struct ReviewView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    let id: String
    @State private var review: Review?
    @State private var error: String?
    @AppStorage("textSize") private var size = 0

    var body: some View {
        Group {
            if let r = review {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        let items = r.items ?? []
                        let score = r.attempt.score ?? 0, total = r.attempt.total ?? items.count
                        VStack(alignment: .leading, spacing: 4) {
                            Text(r.attempt.title).font(Fonts.label).foregroundStyle(Theme.muted)
                            Text("\(score) of \(total)").font(Fonts.font(32, .extrabold, relativeTo: .largeTitle)).foregroundStyle(Theme.ink)
                            Text("\(pct(score, total))% right").font(Fonts.body).foregroundStyle(Theme.muted)
                        }
                        ForEach(Array(items.enumerated()), id: \.offset) { i, it in
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Question \(i + 1) · \(it.q.subject)").font(Fonts.label).foregroundStyle(Theme.muted)
                                Text(it.q.stem).font(Fonts.font(CGFloat([17, 19, 21][max(0, min(2, size))]), .bold)).foregroundStyle(Theme.ink)
                                AnsweredOptions(q: it.q, chosen: it.chosen, stats: it.stats, size: CGFloat([17, 19, 21][max(0, min(2, size))]))
                                ResultLine(q: it.q, chosen: it.chosen, stats: it.stats, seconds: it.seconds)
                                Explanation(q: it.q, chosen: it.chosen, size: CGFloat([17, 19, 21][max(0, min(2, size))]))
                            }
                            .padding(.vertical, 8)
                            Divider().overlay(Theme.line)
                        }
                    }
                    .padding(16)
                }
            } else if let error {
                ErrorState(message: error) { Task { await load() } }
            } else { Loading() }
        }
        .background(Theme.bg)
        .protected(model.user?.id)
        .navigationTitle("Review")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Done") { dismiss() } } }
        .task { await load() }
    }

    private func load() async {
        do { review = try await model.api.review(id); error = nil } catch { self.error = error.localizedDescription }
    }
}
