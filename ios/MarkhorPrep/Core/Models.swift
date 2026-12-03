import Foundation

// The JSON the server sends (server/routes.ts, server/study.ts, server/app.ts). Every field the app can live without
// is optional, so the server can add or drop fields without breaking older app versions.

// MARK: - Account

struct User: Codable, Equatable {
    var id: String
    var name: String
    var email: String?
    var phone: String?
    var plan: String?
    var role: String?
    var planExpiresAt: String?
    var methods: [String]?

    var isFree: Bool { (plan ?? "free") == "free" && (role ?? "student") == "student" }
    var firstName: String { name.trimmingCharacters(in: .whitespaces).components(separatedBy: " ").first ?? "" }
}

struct MeResponse: Codable { var user: User? }

struct AuthConfig: Codable {
    var email: Bool?
    var emailVerification: Bool?
    var passwordReset: Bool?
    var phone: Bool?
    var google: Bool?
    var apple: Bool?
}

struct SignInResult: Codable {
    var ok: Bool?
    var status: String?
    var created: Bool?
    var token: String?
}

struct StatusResult: Codable { var status: String?; var ok: Bool? }

struct GoogleConfig: Codable { var webClientId: String? }
struct Support: Codable { var email: String?; var whatsapp: String?; var site: String? }

struct AppConfig: Codable {
    var minVersion: Int?
    var latestVersion: Int?
    var checkinSeconds: Int?
    var google: GoogleConfig?
    var support: Support?
}

struct BankSubject: Codable, Hashable { var name: String; var chapters: [String] }

struct Bank: Codable, Identifiable, Hashable {
    var id: String
    var name: String
    var short: String?
    var blurb: String?
    var subjects: [BankSubject]
    var shortName: String { short ?? name }
}

// MARK: - Devices

struct Device: Codable, Identifiable {
    var id: String
    var label: String
    var created_at: Double?
    var last_seen_at: Double?
    var active: Bool?
    var platform: String?
}

struct ClaimResponse: Codable {
    var status: String
    var devices: [Device]?
    var next_allowed_at: String?
    var token: String?
}

struct CheckResponse: Codable { var status: String; var active_label: String? }

struct RemoveResponse: Codable { var status: String; var devices: [Device]?; var next_allowed_at: String? }

// MARK: - Study

struct ChapterCount: Codable {
    var subject: String
    var chapter: String
    var total: Int?
    var open: Int?
    var answered: Int?
    var correct: Int?
}

struct PastPaper: Codable { var year: Int; var count: Int? }

struct Catalog: Codable {
    var paid: Bool?
    var bank: String?
    var chapters: [ChapterCount]?
    var papers: [PastPaper]?
    var mocks: Int?
    var mockReady: Bool?
    var miniReady: Bool?
    var miniUsed: Bool?
    var miniOpen: String?

    /// Questions open to this account (and in all) for some subjects and chapters; none picked means all.
    func counts(subjects: [String], chapters: [String] = []) -> (open: Int, total: Int) {
        let rows = (self.chapters ?? []).filter { (subjects.isEmpty || subjects.contains($0.subject)) && (chapters.isEmpty || chapters.contains($0.chapter)) }
        return (rows.reduce(0) { $0 + ($1.open ?? 0) }, rows.reduce(0) { $0 + ($1.total ?? 0) })
    }
}

struct Question: Codable, Hashable {
    var id: String
    var subject: String
    var chapter: String?
    var topic: String?
    var stem: String
    var options: [String]
}

struct FullQuestion: Codable, Hashable {
    var id: String
    var subject: String
    var chapter: String?
    var topic: String?
    var difficulty: String?
    var source: String?
    var stem: String
    var options: [String]
    var answer: Int
    var why: String?
    var wrong: [String: String]?

    func wrongFor(_ i: Int) -> String? { wrong?[String(i)] }
}

struct Stats: Codable, Hashable {
    var n: Int?
    var picks: [Int]?
    func share(_ k: Int) -> Int? {
        guard let n, n > 0, let picks, k < picks.count else { return nil }
        return Int((Double(picks[k]) * 100 / Double(n)).rounded())
    }
}

struct SittingItem: Codable {
    var idx: Int
    var q: Question
    var answer: Int?
    var flagged: Bool?
    var checked: Bool?
    var bookmarked: Bool?
    var seconds: Int?
    var reveal: FullQuestion?
    var stats: Stats?
}

struct Sitting: Codable {
    var id: String
    var kind: String
    var mode: String
    var title: String
    var startedAt: Double?
    var deadlineAt: Double?
    var now: Double?
    var items: [SittingItem]
    var finished: Bool?
}

struct StartResult: Codable { var id: String; var count: Int?; var short: Bool?; var attempt: Sitting? }

struct CheckAnswerResult: Codable { var answer: Int; var reveal: FullQuestion; var stats: Stats? }
struct Peek: Codable { var reveal: FullQuestion; var stats: Stats? }
struct QuietCheck: Codable { var answer: Int }

struct TestResult: Codable, Identifiable {
    var id: String
    var kind: String
    var title: String
    var date: String
    var score: Int?
    var total: Int?
    var minutes: Int?
}

struct ReviewItem: Codable {
    var q: FullQuestion
    var chosen: Int?
    var flagged: Bool?
    var seconds: Int?
    var stats: Stats?
}

struct Review: Codable { var attempt: TestResult; var items: [ReviewItem]? }
struct FinishResult: Codable { var id: String; var review: Review? }
struct HistoryResponse: Codable { var tests: [TestResult]? }

struct ChapterStat: Codable { var chapter: String; var answered: Int?; var available: Int?; var correct: Int? }

struct SubjectStat: Codable {
    var subject: String
    var chapters: [ChapterStat]?
    var answered: Int { (chapters ?? []).reduce(0) { $0 + ($1.answered ?? 0) } }
    var available: Int { (chapters ?? []).reduce(0) { $0 + ($1.available ?? 0) } }
}

struct DayActivity: Codable { var date: String; var answered: Int?; var correct: Int? }

struct Resume: Codable {
    var title: String
    var done: Int?
    var total: Int?
    var href: String?
    /// The open test's id, from the website link "/test?id=…".
    var attemptId: String? {
        guard let href, let r = href.range(of: "id=") else { return nil }
        let id = href[r.upperBound...].prefix { $0 != "&" }
        return id.isEmpty ? nil : String(id)
    }
}

struct Dashboard: Codable {
    var bank: String?
    var dailyGoal: Int?
    var daily: [DayActivity]?
    var mistakesToRetry: Int?
    var resume: Resume?
    var subjects: [SubjectStat]?
}

struct Mistake: Codable { var q: FullQuestion; var chosen: Int?; var date: String? }
struct MistakesResponse: Codable { var mistakes: [Mistake]? }
struct BookmarkResult: Codable { var on: Bool? }
struct OkResponse: Codable { var ok: Bool? }

/// What a new test asks for (POST /api/study/start).
struct StartRequest: Encodable {
    var kind: String
    var bank: String? = nil
    var subject: String? = nil
    var subjects: [String]? = nil
    var chapters: [String]? = nil
    var filters: [String]? = nil
    var tutor: Bool? = nil
    var timed: Bool? = nil
    var count: Int? = nil
    var mock: Int? = nil
    var paper: Int? = nil
    var ids: [String]? = nil
    var title: String? = nil
}
