import AppIntents

struct ForegroundAppIntent: AppIntent {
    static var title: LocalizedStringResource { "アプリを起動させるAppIntent" }

    // iOS26以上はopenAppWhenRunがdeprecatedなので、iOS26以上の場合にはsupportedModesを使いましょう
    static var openAppWhenRun: Bool { true }

    @MainActor
    func perform() async throws -> some IntentResult {
        .result()
    }
}
