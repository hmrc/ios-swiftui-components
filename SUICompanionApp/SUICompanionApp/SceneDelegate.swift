import UIKit
import SwiftUI

final class SceneDelegate: UIResponder, UISceneDelegate {
    
    /*
     NOTE:
     In order to capture screenshots of views after they have animated (e.g DonutChartView) I needed to remove the
     standard SwiftUI entry point (SUICompanionAppApp) and replace it with an old-skool AppDelegate entry point.

     This allows ScreenshotableView to actually replace the main UI on screen and so trigger the onAppear event
     */
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }
        window = UIWindow(windowScene: windowScene)
        let mainView = MainView()
        window?.rootViewController = UIHostingController(rootView: mainView)
        window?.makeKeyAndVisible()
    }
}
