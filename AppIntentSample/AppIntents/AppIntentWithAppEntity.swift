import AppIntents

struct AppIntentWithAppEntity: AppIntent {
    static var title: LocalizedStringResource { "AppEntityを引数に取って、同じものをそのまま返すAppIntent" }

    @Parameter(title: "SampleEntityのプロパティ")
    var sample: SampleEntity

    @MainActor
    func perform() async throws -> some IntentResult & ReturnsValue<SampleEntity> & ProvidesDialog {
        .result(value: sample, dialog: IntentDialog("\(sample.title)を受け取りました"))
    }
}

struct SampleEntity: AppEntity {
    var id: UUID
    var title: String
    var index: Int

    var displayRepresentation: DisplayRepresentation {
        let display = DisplayRepresentation(
            title: "\(title)",
            subtitle: "\(index)"
        )
        return display
    }

    static var typeDisplayRepresentation: TypeDisplayRepresentation {
        "SampleEntityのtypeDisplayRepresentation"
    }

    static var defaultQuery = SampleQuery()
}

struct SampleQuery: EntityQuery {
    func entities(for identifiers: [UUID]) async throws -> [SampleEntity] {
        zip(identifiers.indices, identifiers).map { (index, id) in
            // 通常はSwiftDataやUserDefaultsなどに保存されている値を取得する
            .init(id: id, title: "entities \(id.uuidString) title (\(index + 1)/\(identifiers.count))", index: index)
        }
    }
    
    func suggestedEntities() async throws -> [SampleEntity] {
        let id = UUID()
        return (0...3).map { index in
            // 通常はSwiftDataやUserDefaultsなどに保存されている値を取得する
            .init(id: id, title: "suggestedEntities \(id.uuidString) title", index: index)
        }
    }
}
