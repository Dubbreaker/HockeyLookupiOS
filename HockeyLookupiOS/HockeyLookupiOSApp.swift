import SwiftUI
import GoogleMobileAds

@main
struct HockeyLookupApp: App {
    
    @StateObject private var appState = AppState()
    
    init() {
        MobileAds.shared.start(completionHandler: nil)
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
        }
    }
}
