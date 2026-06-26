import SwiftUI

@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            //ContentView()
            ModelLoadingView()
                .frame(minWidth: 100, minHeight: 650)
        }
    }
}
