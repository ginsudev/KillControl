//
//  ProtectionResolver.swift
//  KillControl
//

import KillControlC

/// Why an app shouldn't be killed.
enum Protection {
    case nowPlaying
    case whitelisted
}

/// Finds whether an app is protected from being killed.
enum ProtectionResolver {
    static func resolve(for identifier: String) -> Protection? {
        let settings = PreferenceManager.shared.settings
        if settings.excludesNowPlaying,
           let media = SBMediaController.sharedInstance(),
           media.nowPlayingApplication()?.bundleIdentifier == identifier,
           !media.isPaused() {
            return .nowPlaying
        }
        return settings.whitelist.contains(identifier) ? .whitelisted : nil
    }
}
