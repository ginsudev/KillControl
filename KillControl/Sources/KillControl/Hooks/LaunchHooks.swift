//
//  LaunchHooks.swift
//  KillControl
//

import CydiaSubstrate
import KillControlC
import Shook
import UIKit

/// Follows which app is in front.
@HookGroup
final class LaunchHooks {

    @ClassHook("SpringBoard", type: SpringBoard.self)
    final class SpringBoard_Hook {

        /// The display is only an `SBApplication` when an app is in front.
        @Hook("frontDisplayDidChange:")
        func frontDisplayDidChange(_ display: AnyObject?) {
            orig.frontDisplayDidChange(display)
            LaunchRuleManager.shared.frontApplicationDidChange((display as? SBApplication)?.bundleIdentifier)
        }
    }
}
