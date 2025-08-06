import AppIntents

struct SampleAppShortcutsProvider: AppShortcutsProvider {
    @AppShortcutsBuilder static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: AppIntentWithAppEnum(),
            phrases: [
                // 「サンプルアプリでイーナムを使う」でSiriが反応するようになる
                // 注意：日本語で発話する場合、英語と日本語が混じってると反応しづらい
                "\(.applicationName)でイーナムを使う",
            ],
            shortTitle: "AppEnumを引数にとるAppIntent",
            systemImageName: "swift",
        )
    }

    static var shortcutTileColor: ShortcutTileColor { .orange }
}
