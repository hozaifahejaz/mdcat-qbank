import Foundation
import UIKit

/// Any answer that isn't 2xx, read from the server's { error: { code, message } }. Status 0 means the request never
/// reached the server. The message is written for students and can be shown as it is.
struct APIError: Error, LocalizedError {
    var status: Int
    var code: String
    var message: String
    var attempt: String? = nil

    var errorDescription: String? { message }
    var isOffline: Bool { status == 0 }

    static let offline = APIError(status: 0, code: "offline", message: "You seem to be offline. Check your connection and try again.")
}

/// Answers any screen can cause that the whole app must act on.
enum SessionEvent { case signedOut, locked, updateRequired }

/// One method per endpoint of the website's API. Every call sends the session secret when there is one and the app's
/// headers (X-Client: ios); a new secret in an answer (sign-in, device takeover) is saved at once.
final class API {
    static let shared = API()

    #if DEBUG
    /// A debug build can talk to a branch preview: launch with -apiBase https://<branch>.mdcat-qbank.pages.dev
    let base = UserDefaults.standard.string(forKey: "apiBase") ?? "https://markhorprep.com"
    #else
    let base = "https://markhorprep.com"
    #endif

    let version = Int(Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "1") ?? 1
    var onEvent: ((SessionEvent) -> Void)?

    private let session: URLSession = {
        let c = URLSessionConfiguration.default
        c.timeoutIntervalForRequest = 30
        c.httpCookieStorage = nil
        c.httpShouldSetCookies = false
        c.urlCache = nil
        return URLSession(configuration: c)
    }()

    private let decoder = JSONDecoder()
    private let encoder = JSONEncoder()

    // MARK: Plumbing

    private func call(_ method: String, _ path: String, body: Data? = nil) async throws -> Data {
        guard let url = URL(string: base + path) else { throw APIError.offline }
        var r = URLRequest(url: url)
        r.httpMethod = method
        if let t = Keychain.token { r.setValue("Bearer \(t)", forHTTPHeaderField: "Authorization") }
        r.setValue("ios", forHTTPHeaderField: "X-Client")
        r.setValue(String(version), forHTTPHeaderField: "X-App-Version")
        r.setValue("MarkhorPrep-iOS/\(version)", forHTTPHeaderField: "User-Agent")
        r.setValue("application/json", forHTTPHeaderField: "Accept")
        if let body {
            r.httpBody = body
            r.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }
        let data: Data, response: URLResponse
        do { (data, response) = try await session.data(for: r) } catch { throw APIError.offline }
        let status = (response as? HTTPURLResponse)?.statusCode ?? 0
        guard (200..<300).contains(status) else { throw error(status, data) }
        if let o = try? JSONSerialization.jsonObject(with: data) as? [String: Any], let t = o["token"] as? String { Keychain.token = t }
        return data
    }

    private func error(_ status: Int, _ data: Data) -> APIError {
        let o = (try? JSONSerialization.jsonObject(with: data) as? [String: Any])?["error"] as? [String: Any]
        let code = o?["code"] as? String ?? "http_\(status)"
        let fallback = status >= 500 ? "Something went wrong on our side. Please try again in a moment." : "Something went wrong. Please try again."
        let e = APIError(status: status, code: code, message: o?["message"] as? String ?? fallback, attempt: o?["attempt"] as? String)
        let event: SessionEvent? = switch (status, code) {
        case (401, "signed_out"): .signedOut
        case (423, _): .locked
        case (426, _): .updateRequired
        default: nil
        }
        if let event {
            if event == .signedOut { Keychain.token = nil }
            DispatchQueue.main.async { self.onEvent?(event) }
        }
        return e
    }

    private func get<T: Decodable>(_ path: String) async throws -> T {
        try decode(try await call("GET", path))
    }

    private func post<T: Decodable>(_ path: String, _ body: [String: Any?] = [:]) async throws -> T {
        let clean = body.compactMapValues { $0 }
        return try decode(try await call("POST", path, body: try JSONSerialization.data(withJSONObject: clean)))
    }

    private func decode<T: Decodable>(_ data: Data) throws -> T {
        do { return try decoder.decode(T.self, from: data) } catch {
            throw APIError(status: 200, code: "bad_answer", message: "Something went wrong. Please try again.")
        }
    }

    private func q(_ pairs: [(String, String?)]) -> String {
        var c = URLComponents()
        c.queryItems = pairs.compactMap { k, v in v.flatMap { $0.isEmpty ? nil : URLQueryItem(name: k, value: $0) } }
        return c.queryItems?.isEmpty == false ? "?" + (c.percentEncodedQuery ?? "") : ""
    }

    // MARK: App

    func appConfig() async throws -> AppConfig { try await get("/api/app/config") }
    func authConfig() async throws -> AuthConfig { try await get("/api/auth/config") }
    func banks() async throws -> [Bank] { try await get("/api/study/banks") }

    // MARK: Account

    func me() async throws -> User? { (try await get("/api/auth/me") as MeResponse).user }

    func rename(_ name: String) async throws -> User? {
        let data = try await call("PATCH", "/api/auth/me", body: try JSONSerialization.data(withJSONObject: ["name": name]))
        return (try decode(data) as MeResponse).user
    }

    func signIn(email: String, password: String) async throws -> SignInResult {
        try await post("/api/auth/signin", ["email": email, "password": password, "deviceKey": Keychain.deviceKey])
    }

    func signUp(name: String, email: String, password: String) async throws -> SignInResult {
        try await post("/api/auth/signup", ["name": name, "email": email, "password": password, "deviceKey": Keychain.deviceKey])
    }

    func forgot(email: String) async throws -> StatusResult {
        try await post("/api/auth/forgot", ["email": email, "deviceKey": Keychain.deviceKey])
    }

    func resend(email: String) async throws -> StatusResult {
        try await post("/api/auth/resend-verification", ["email": email, "deviceKey": Keychain.deviceKey])
    }

    func google(idToken: String) async throws -> SignInResult {
        try await post("/api/auth/google/native", ["idToken": idToken, "deviceKey": Keychain.deviceKey])
    }

    func apple(idToken: String, name: String?) async throws -> SignInResult {
        try await post("/api/auth/apple/native", ["idToken": idToken, "name": name, "deviceKey": Keychain.deviceKey])
    }

    func signOut() async {
        _ = try? await post("/api/auth/signout") as OkResponse
        Keychain.token = nil
    }

    func deleteAccount(password: String?) async throws {
        let _: OkResponse = try await post("/api/auth/delete-account", ["password": password])
        Keychain.token = nil
    }

    // MARK: Devices

    func claim() async throws -> ClaimResponse {
        try await post("/api/device/claim", ["deviceKey": Keychain.deviceKey, "label": Self.deviceLabel])
    }

    func check() async throws -> CheckResponse { try await post("/api/device/check", ["deviceKey": Keychain.deviceKey]) }
    func devices() async throws -> [Device] { try await get("/api/device/list") }
    func removeDevice(_ id: String) async throws -> RemoveResponse { try await post("/api/device/remove", ["id": id]) }

    static var deviceLabel: String { UIDevice.current.userInterfaceIdiom == .pad ? "iPad app" : "iPhone app" }

    // MARK: Study

    func catalog(_ bank: String) async throws -> Catalog { try await get("/api/study/catalog" + q([("bank", bank)])) }

    func start(_ r: StartRequest) async throws -> StartResult {
        try decode(try await call("POST", "/api/study/start", body: try encoder.encode(r)))
    }

    /// An open sitting, or nil when it has already been submitted.
    func attempt(_ id: String) async throws -> Sitting? {
        let data = try await call("GET", "/api/study/attempt" + q([("id", id)]))
        if let o = try? JSONSerialization.jsonObject(with: data) as? [String: Any], o["finished"] as? Bool == true { return nil }
        return try decode(data)
    }

    func answer(id: String, idx: Int, answer: Int?, flagged: Bool, seconds: Int) async throws {
        let body: [String: Any] = ["id": id, "idx": idx, "answer": answer.map { $0 as Any } ?? NSNull(), "flagged": flagged, "seconds": seconds]
        _ = try await call("POST", "/api/study/answer", body: try JSONSerialization.data(withJSONObject: body))
    }

    func check(id: String, idx: Int, answer: Int, seconds: Int) async throws -> CheckAnswerResult {
        try await post("/api/study/check", ["id": id, "idx": idx, "answer": answer, "seconds": seconds])
    }

    func peek(id: String, idx: Int) async throws -> Peek { try await get("/api/study/peek" + q([("id", id), ("idx", String(idx))])) }

    func checkQuiet(id: String, idx: Int, answer: Int, seconds: Int) async throws -> Int {
        (try await post("/api/study/check", ["id": id, "idx": idx, "answer": answer, "quiet": true, "seconds": seconds]) as QuietCheck).answer
    }

    func finish(_ id: String) async throws -> FinishResult { try await post("/api/study/finish", ["id": id]) }
    func review(_ id: String) async throws -> Review { try await get("/api/study/review" + q([("id", id)])) }
    func history() async throws -> [TestResult] { (try await get("/api/study/history") as HistoryResponse).tests ?? [] }
    func dashboard() async throws -> Dashboard { try await get("/api/study/dashboard") }
    func mistakes() async throws -> [Mistake] { (try await get("/api/study/mistakes") as MistakesResponse).mistakes ?? [] }

    func bookmark(_ questionId: String, on: Bool) async throws {
        let _: BookmarkResult = try await post("/api/study/bookmark", ["questionId": questionId, "on": on])
    }

    func report(_ questionId: String, reason: String, details: String) async throws {
        let _: OkResponse = try await post("/api/study/report", ["questionId": questionId, "reason": reason, "details": details])
    }
}
