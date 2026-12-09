import SwiftUI
import Capacitor
import InsiderMobile

@main
struct CapacitorApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            CapacitorView()
                .ignoresSafeArea()
                // SwiftUI delivers links here, past the scene delegate the Insider SDK hooks,
                // so its URL swizzles are off (Info.plist) and links are handed over by hand.
                .onOpenURL { url in
                    Insider.handle(url)
                    SceneDelegateProxy.shared.handle(openURL: url)
                }
                .onContinueUserActivity(NSUserActivityTypeBrowsingWeb) { activity in
                    Insider.handleUniversalLink(activity)
                    SceneDelegateProxy.shared.handle(userActivity: activity)
                }
        }
    }
}
