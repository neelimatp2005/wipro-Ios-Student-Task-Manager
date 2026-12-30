import SwiftUI

/// The starting point of the app.
@main
struct StudentTaskManagerApp: App {
    // One shared store that lives as long as the app does.
    @State private var store = TaskStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(store)
        }
    }
}
