import SwiftUI

struct MocksView: View {
    @Environment(AppModel.self) private var model
    @State private var catalog: Catalog?
    @State private var history: [TestResult] = []
    @State private var error: String?
    @State private var note: APIError?
    @State private var busy: String?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("Mocks").font(Fonts.font(32, .extrabold, relativeTo: .largeTitle)).tracking(-1.1).foregroundStyle(Theme.ink)
                if let cat = catalog {
                    let paid = cat.paid ?? false
                    let taken = Dictionary(history.filter { $0.kind == "mock" }.map { ($0.title, $0) }, uniquingKeysWith: { a, _ in a })
                    let mocks = max(0, cat.mocks ?? 0)
                    let next = (1...max(1, mocks)).first { taken["Full mock \($0)"] == nil } ?? 1
                    if let note {
                        Note(note.message, note.code == "needs_pass" ? .warn : .bad)
                        if note.code == "needs_pass" { PassLine() }
                    }
                    if paid && (cat.mockReady ?? false) && taken["Full mock \(next)"] == nil {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Up next").font(Fonts.font(13, .medium)).opacity(0.8)
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Full mock \(next)").font(Fonts.font(24, .extrabold, relativeTo: .title)).tracking(-0.7)
                                Text("180 MCQs · 3 hours · split like the real paper").font(Fonts.small).opacity(0.8)
                            }
                            Button { start("mock\(next)", StartRequest(kind: "mock", mock: next)) } label: {
                                Text(busy == "mock\(next)" ? "Starting…" : "Start the mock").font(Fonts.font(15, .bold)).foregroundStyle(Color(UIColor(hex: 0x2F55F0)))
                                    .frame(maxWidth: .infinity, minHeight: 46).background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(.white))
                            }
                            .buttonStyle(Pressable()).disabled(busy != nil)
                        }
                        .foregroundStyle(.white).padding(20).frame(maxWidth: .infinity, alignment: .leading)
                        .background(RoundedRectangle(cornerRadius: 22, style: .continuous).fill(Theme.blue))
                    } else {
                        Text("180 MCQs in 3 hours, split by subject like the real paper.").font(Fonts.small).foregroundStyle(Theme.muted)
                    }

                    if !paid {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Your free mini mock").font(Fonts.headline).foregroundStyle(Theme.ink)
                            if let mini = history.first(where: { $0.kind == "mini-mock" }) {
                                Text("\(mini.score ?? 0)/\(mini.total ?? 0) on \(shortDate(mini.date))").font(Fonts.body).foregroundStyle(Theme.ink)
                                Button("Review answers") { model.openReview = mini.id }.font(Fonts.bodySemibold).foregroundStyle(Theme.blue)
                            } else if let open = cat.miniOpen {
                                Text("You started your mini mock. Its clock keeps running, so finish it while you can.").font(Fonts.small).foregroundStyle(Theme.muted)
                                MainButton("Resume the mini mock") { model.openTest = open }
                            } else if (cat.miniReady ?? false) && !(cat.miniUsed ?? false) {
                                Text("30 questions in 30 minutes, in the real paper's proportions. One per free account.").font(Fonts.small).foregroundStyle(Theme.muted)
                                MainButton("Start the mini mock", busy: busy == "mini") { start("mini", StartRequest(kind: "mini-mock")) }
                            } else {
                                Text("Opens once the free set has a few more questions.").font(Fonts.small).foregroundStyle(Theme.muted)
                            }
                        }
                        .padding(16).frame(maxWidth: .infinity, alignment: .leading).card()
                    }

                    Text("Full mocks").font(Fonts.headline).foregroundStyle(Theme.ink)
                    if !(cat.mockReady ?? false) || mocks == 0 {
                        EmptyState(title: "Mocks open soon", text: "Full-length mocks open once the question bank has enough questions in every subject.")
                    } else {
                        list {
                            if !paid { PassLine().padding(.vertical, 12) }
                            ForEach(1...mocks, id: \.self) { k in
                                let t = taken["Full mock \(k)"]
                                row("Full mock \(k)", t.map { "\($0.score ?? 0)/\($0.total ?? 0) · \(pct($0.score ?? 0, $0.total ?? 0))% · \(shortDate($0.date))" } ?? "180 MCQs · 3 hours", last: k == mocks) {
                                    if let t { Button("Review") { model.openReview = t.id }.foregroundStyle(Theme.blue) }
                                    else if paid { Button(busy == "mock\(k)" ? "Starting…" : "Start") { start("mock\(k)", StartRequest(kind: "mock", mock: k)) }.foregroundStyle(Theme.blue) }
                                }
                            }
                        }
                    }

                    Text("Past papers").font(Fonts.headline).foregroundStyle(Theme.ink)
                    let papers = cat.papers ?? []
                    if papers.isEmpty {
                        EmptyState(title: "Past papers coming soon", text: "MDCAT papers from recent years, each with a full explanation on every question.")
                    } else {
                        list {
                            if !paid { PassLine().padding(.vertical, 12) }
                            ForEach(Array(papers.enumerated()), id: \.element.year) { i, p in
                                let t = history.first { $0.kind == "past-paper" && $0.title.hasSuffix(String(p.year)) }
                                row("MDCAT \(p.year)", t.map { "\($0.score ?? 0)/\($0.total ?? 0) · \(shortDate($0.date))" } ?? "\(p.count ?? 0) MCQs", last: i == papers.count - 1) {
                                    if let t { Button("Review") { model.openReview = t.id }.foregroundStyle(Theme.blue) }
                                    if paid { Button(t == nil ? "Start" : "Retake") { start("paper\(p.year)", StartRequest(kind: "past-paper", paper: p.year)) }.foregroundStyle(Theme.blue) }
                                }
                            }
                        }
                    }
                } else if let error {
                    ErrorState(message: error) { Task { await load() } }
                } else {
                    Loading().frame(height: 240)
                }
            }
            .padding(.horizontal, 20).padding(.top, 8).padding(.bottom, 24)
        }
        .background(Theme.bg)
        .toolbar(.hidden, for: .navigationBar)
        .refreshable { await load() }
        .task { await load() }
    }

    private func list<C: View>(@ViewBuilder _ c: () -> C) -> some View {
        VStack(alignment: .leading, spacing: 0) { c() }.padding(.horizontal, 16).card()
    }

    private func row<T: View>(_ title: String, _ sub: String, last: Bool, @ViewBuilder trailing: () -> T) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(Fonts.bodySemibold).foregroundStyle(Theme.ink)
                Text(sub).font(Fonts.font(13, .regular)).foregroundStyle(Theme.muted)
            }
            Spacer()
            HStack(spacing: 16) { trailing() }.font(Fonts.bodySemibold).disabled(busy != nil)
        }
        .frame(minHeight: 60)
        .overlay(alignment: .bottom) { if !last { Rectangle().fill(Theme.line).frame(height: 1) } }
    }

    private func load() async {
        do {
            async let c = model.api.catalog("mdcat")
            async let h = model.api.history()
            (catalog, history) = try await (c, h)
            error = nil
        } catch { if catalog == nil { self.error = error.localizedDescription } }
    }

    private func start(_ key: String, _ r: StartRequest) {
        busy = key; note = nil
        Task { note = await startTest(model, r); busy = nil }
    }
}
