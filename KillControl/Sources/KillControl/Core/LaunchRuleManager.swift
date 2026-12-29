//
//  LaunchRuleManager.swift
//  KillControl
//

import Foundation

/// Kills or opens the user's chosen apps when another one opens.
final class LaunchRuleManager {
    static let shared = LaunchRuleManager()

    private var frontApplication: String?

    private init() { }

    /// - Parameter identifier: The app in front, or nil if there isn't one.
    func frontApplicationDidChange(_ identifier: String?) {
        guard identifier != frontApplication else { return }
        frontApplication = identifier
        guard let identifier else { return }

        let settings = PreferenceManager.shared.settings
        // Leaves out the app that just opened, in case it's in its own list.
        if let rule = settings.killRule, rule.trigger == identifier {
            KillAppsUseCase()(only: rule.targets.subtracting([identifier]))
        }
        if let rule = settings.openRule, rule.trigger == identifier {
            rule.targets.subtracting([identifier]).forEach { OpenInBackgroundUseCase()($0) }
        }
    }
}
