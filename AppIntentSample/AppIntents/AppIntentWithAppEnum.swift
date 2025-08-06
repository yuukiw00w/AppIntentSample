import AppIntents

struct AppIntentWithAppEnum: AppIntent {
    static var title: LocalizedStringResource { "AppEnumを引数に取るAppIntent" }

    @Parameter(title: "SampleEnumのプロパティ")
    var sample: SampleEnum

    @MainActor
    func perform() async throws -> some IntentResult & ReturnsValue<SampleEnum> & ProvidesDialog {
        .result(value: sample, dialog: IntentDialog("\(sample.rawValue)を受け取りました"))
    }
}

enum SampleEnum: String {
    case option1
    case option2
}

extension SampleEnum: AppEnum {
    static var caseDisplayRepresentations: [SampleEnum: DisplayRepresentation] {
        [
            .option1: DisplayRepresentation(
                title: "option1 title",
                subtitle: "option1 subtitle"
            ),
            .option2: DisplayRepresentation(
                title: "option2 title",
                subtitle: "option2 subtitle"
            ),
        ]
    }

    static var typeDisplayRepresentation: TypeDisplayRepresentation {
        TypeDisplayRepresentation(
            name: "SampleEnumのTypeDisplayRepresentation",
        )
    }
}
