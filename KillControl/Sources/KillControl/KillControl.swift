//
//  KillControl.swift
//  KillControl
//

import KillControlC
import UIKit

// MARK: - Tweak

@objc(KillControlTweak)
@objcMembers
public final class KillControlTweak: NSObject {

    public static func setup() {
        PreferenceManager.shared.loadSettings()
        let settings = PreferenceManager.shared.settings
        guard settings.isEnabled else { return }

        SwitcherHooks.activate()
        BadgeHooks.activate()
        if settings.lock.isEnabled {
            LockHooks.activate()
        }
        if settings.killRule != nil || settings.openRule != nil {
            LaunchHooks.activate()
        }
    }
}
