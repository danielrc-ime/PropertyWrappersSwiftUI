import SwiftUI

@main
struct MyApp: App {
    
//    @StateObject var currentTheme = Theme()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(Theme())
        }
    }
}
