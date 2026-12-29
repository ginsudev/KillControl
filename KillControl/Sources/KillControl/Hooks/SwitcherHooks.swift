//
//  SwitcherHooks.swift
//  KillControl
//

import CydiaSubstrate
import KillControlC
import Shook
import UIKit

/// Adds gestures to the cards in the app switcher.
@HookGroup
final class SwitcherHooks {

    @ClassHook("SBFluidSwitcherViewController", type: SBFluidSwitcherViewController.self)
    final class SBFluidSwitcherViewController_Hook {

        @Hook("scrollViewKillingProgressUpdated:translation:isDragging:decelerationTargetProgress:forContainer:")
        func killingProgressUpdated(
            _ progress: CGFloat,
            _ translation: CGPoint,
            _ isDragging: Bool,
            _ targetProgress: CGFloat,
            _ container: AnyObject?
        ) {
            orig.killingProgressUpdated(progress, translation, isDragging, targetProgress, container)
            guard PreferenceManager.shared.settings.swipeDownKillsAll else { return }
            SwipeManager.shared.swipeDidMove(progress: progress, isDragging: isDragging, in: target)
        }
    }

    @ClassHook("SBFluidSwitcherItemContainer", type: SBFluidSwitcherItemContainer.self)
    final class SBFluidSwitcherItemContainer_Hook {

        /// Called when the card is created.
        @Hook("_addPageView")
        func addPageView() {
            orig.addPageView()
            guard let touches = PreferenceManager.shared.settings.whitelistTouches,
                  target.gestureRecognizers?.contains(where: { $0 is WhitelistGestureRecognizer }) != true
            else { return }
            target.addGestureRecognizer(WhitelistGestureRecognizer(touches: touches))
        }

        @Hook("_scrollViewShouldPanGestureTryToBegin:")
        func shouldPanGestureTryToBegin(_ scrollView: AnyObject?) -> Bool {
            if PreferenceManager.shared.settings.preventsSwipe,
               (target.appLayout?.allItems() ?? []).contains(where: {
                   $0.bundleIdentifier.flatMap(ProtectionResolver.resolve) != nil
               }) {
                return false
            }
            return orig.shouldPanGestureTryToBegin(scrollView)
        }
    }
}
