import AppIntents

struct SimpleAppIntent: AppIntent {
    static var title: LocalizedStringResource { "一番単純な何もしないAppIntent" }
    
    @MainActor
    func perform() async throws -> some IntentResult {
        print("呼び出すとperformが実行される")
        return .result()
    }
}
