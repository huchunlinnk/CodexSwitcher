import SwiftUI

@main
struct CodexSwitcherApp: App {
    @StateObject private var store = ConfigStore()
    
    var body: some Scene {
        Window("CodexSwitcher", id: "main") {
            MainWindowView()
                .environmentObject(store)
        }
        .defaultSize(width: 600, height: 420)
        .commands {
            CommandGroup(replacing: .newItem) { }
        }
    }
}
