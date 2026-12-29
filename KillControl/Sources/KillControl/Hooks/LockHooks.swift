//
//  LockHooks.swift
//  KillControl
//

import CydiaSubstrate
import KillControlC
import Shook
import UIKit

/// Follows when the device locks and unlocks.
@HookGroup
final class LockHooks {

    @ClassHook("SBLockScreenManager", type: SBLockScreenManager.self)
    final class SBLockScreenManager_Hook {

        @Hook("_setUILocked:")
        func setUILocked(_ isLocked: Bool) {
            orig.setUILocked(isLocked)
            LockManager.shared.lockStateDidChange(isLocked: isLocked)
        }
    }

    @ClassHook("SBLockHardwareButtonActions", type: SBLockHardwareButtonActions.self)
    final class SBLockHardwareButtonActions_Hook {

        @Hook("performSinglePressAction")
        func performSinglePressAction() {
            // Before the original, as that's what locks the device.
            LockManager.shared.lockButtonWasPressed()
            orig.performSinglePressAction()
        }
    }
}
