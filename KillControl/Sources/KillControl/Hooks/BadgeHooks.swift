//
//  BadgeHooks.swift
//  KillControl
//

import CydiaSubstrate
import KillControlC
import Shook
import UIKit

/// Adds a badge to protected apps in the app switcher, and keeps it up to date.
@HookGroup
final class BadgeHooks {

    @ClassHook("SBFluidSwitcherItemContainerHeaderView", type: SBFluidSwitcherItemContainerHeaderView.self)
    final class SBFluidSwitcherItemContainerHeaderView_Hook {

        @Hook("layoutSubviews")
        func layoutSubviews() {
            orig.layoutSubviews()
            BadgeManager.shared.layout(in: target)
        }

        /// The name fades out as its card moves behind another.
        @Hook("_updateTitleAlpha")
        func updateTitleAlpha() {
            orig.updateTitleAlpha()
            BadgeManager.shared.updateAlpha(in: target)
        }
    }

    @ClassHook("SBMediaController", type: SBMediaController.self)
    final class SBMediaController_Hook {

        @Hook("_mediaRemoteNowPlayingApplicationIsPlayingDidChange:")
        func isPlayingDidChange(_ notification: AnyObject?) {
            orig.isPlayingDidChange(notification)
            DispatchQueue.main.async { BadgeManager.shared.refresh() }
        }

        @Hook("_setNowPlayingApplication:")
        func setNowPlayingApplication(_ application: AnyObject?) {
            orig.setNowPlayingApplication(application)
            DispatchQueue.main.async { BadgeManager.shared.refresh() }
        }
    }
}
