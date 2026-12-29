//
//  OpenInBackgroundUseCase.swift
//  KillControl
//

import KillControlC
import UIKit

/// Opens an app without showing it, and adds it to the app switcher.
struct OpenInBackgroundUseCase {
    func callAsFunction(_ identifier: String) {
        guard let springBoard = UIApplication.shared as? SpringBoard,
              let switcher = AppSwitcherResolver.resolve()
        else { return }

        _ = springBoard.launchApplication(withIdentifier: identifier, suspended: true)

        // iOS only adds a card for apps that have been on screen.
        let layouts = switcher.recentAppLayouts() ?? []
        let hasCard = layouts.contains {
            ($0.allItems() ?? []).contains { $0.bundleIdentifier == identifier }
        }
        guard !hasCard, let item = SBDisplayItem.applicationDisplayItem(
            withBundleIdentifier: identifier,
            sceneIdentifier: "sceneID:\(identifier)-default"
        ) else { return }
        if #available(iOS 16.0, *) {
            switcher.addAppLayout?(for: item, windowScene: springBoard.embeddedDisplayWindowScene(), completion: nil)
        } else {
            switcher.addAppLayout?(for: item, completion: nil)
        }

        // New cards go first, but that's where the app on screen should be.
        if let front = layouts.first {
            switcher._addAppLayout(toFront: front)
        }
    }
}
