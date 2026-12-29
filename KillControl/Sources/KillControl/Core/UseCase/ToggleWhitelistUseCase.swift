//
//  ToggleWhitelistUseCase.swift
//  KillControl
//

import UIKit

/// Adds an app to the whitelist, or removes it.
struct ToggleWhitelistUseCase {
    func callAsFunction(_ identifier: String) {
        // Its badge is for the music, so a change to the whitelist wouldn't show.
        guard ProtectionResolver.resolve(for: identifier) != .nowPlaying else { return }
        PreferenceManager.shared.toggleWhitelisted(identifier)
        BadgeManager.shared.refresh()
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
    }
}
