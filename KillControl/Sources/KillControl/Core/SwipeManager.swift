//
//  SwipeManager.swift
//  KillControl
//

import KillControlC
import UIKit

/// Kills every app when a card is swiped down.
final class SwipeManager {
    static let shared = SwipeManager()

    /// How far down to swipe. Swiping up to kill a single app goes from 0 to 1.
    private static let threshold: CGFloat = -0.2

    /// So that a single swipe only counts once.
    private var hasTriggered = false

    private init() { }

    func swipeDidMove(progress: CGFloat, isDragging: Bool, in switcher: UIViewController) {
        guard isDragging else {
            hasTriggered = false
            return
        }
        guard progress <= Self.threshold, !hasTriggered else { return }
        hasTriggered = true

        if PreferenceManager.shared.settings.asksBeforeKilling {
            confirm(in: switcher)
        } else {
            killAll()
        }
    }

    private func confirm(in switcher: UIViewController) {
        let alert = UIAlertController(
            title: "KillControl",
            message: "Are you sure you want to kill all apps?",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Kill", style: .destructive) { [weak self] _ in self?.killAll() })
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        switcher.present(alert, animated: true)
    }

    private func killAll() {
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        KillAppsUseCase()()
    }
}
