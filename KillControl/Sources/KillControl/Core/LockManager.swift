//
//  LockManager.swift
//  KillControl
//

import Foundation

/// Kills apps once the device has been locked for long enough.
final class LockManager {
    static let shared = LockManager()

    private var isLocked = false
    private var lastLockButtonPress = Date.distantPast
    private var timer: DispatchSourceTimer?

    private init() { }

    func lockButtonWasPressed() {
        lastLockButtonPress = Date()
    }

    func lockStateDidChange(isLocked: Bool) {
        guard isLocked != self.isLocked else { return }
        self.isLocked = isLocked
        timer?.cancel()
        timer = nil

        let settings = PreferenceManager.shared.settings.lock
        guard isLocked, !settings.needsLockButton || -lastLockButtonPress.timeIntervalSinceNow <= 2 else { return }

        // Uses the time of day, as other timers stop while the device sleeps. If it's asleep, this waits for it to wake.
        let timer = DispatchSource.makeTimerSource(queue: .main)
        timer.schedule(wallDeadline: .now() + settings.gracePeriod, repeating: 2)
        // iOS puts back the card of the app that was on screen as it closes, so a second pass removes that.
        var remainingPasses = 2
        timer.setEventHandler { [weak self] in
            KillAppsUseCase()(only: settings.chosenApps, ignoresWhitelist: settings.chosenApps != nil)
            remainingPasses -= 1
            guard remainingPasses == 0 else { return }
            self?.timer?.cancel()
            self?.timer = nil
        }
        timer.resume()
        self.timer = timer
    }
}
