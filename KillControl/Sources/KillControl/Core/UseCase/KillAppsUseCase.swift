//
//  KillAppsUseCase.swift
//  KillControl
//

import KillControlC

/// Kills the apps in the app switcher, except for protected ones.
struct KillAppsUseCase {
    /// - Parameters:
    ///   - chosenApps: The only apps to kill, or nil for all of them.
    ///   - ignoresWhitelist: Whether to kill whitelisted apps too. An app that's playing is still left alone.
    func callAsFunction(only chosenApps: Set<String>? = nil, ignoresWhitelist: Bool = false) {
        guard let switcher = AppSwitcherResolver.resolve() else { return }

        for layout in switcher.recentAppLayouts() ?? [] {
            let identifiers = (layout.allItems() ?? []).compactMap(\.bundleIdentifier)
            if let chosenApps, chosenApps.isDisjoint(with: identifiers) { continue }

            let isProtected = identifiers.contains {
                switch ProtectionResolver.resolve(for: $0) {
                case .nowPlaying: return true
                case .whitelisted: return !ignoresWhitelist
                case nil: return false
                }
            }
            guard !isProtected else { continue }
            switcher._remove(layout, forReason: 0)
        }
    }
}
