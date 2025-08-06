import AppIntents

struct AppIntentWithParameter: AppIntent {
    static var title: LocalizedStringResource { "引数を指定して結果を通知するAppIntent" }

    @Parameter(title: "引数")
    var parameter: String

    @MainActor
    func perform() async throws -> some IntentResult & ProvidesDialog {
        // ProvidesDialogを返り値に指定すると結果を通知できます
        .result(dialog: IntentDialog("引数として \(parameter) を受け取りました"))
    }
}
