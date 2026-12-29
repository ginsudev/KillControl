//
//  PreferenceStorage.swift
//  KillControlPrefs
//

import Comet
import Foundation
import GSCore

final class PreferenceStorage: ObservableObject {
    private static let registry: String = {
        let directory = "/var/mobile/Library/Preferences".rootify
        // Comet can't save if the directory is missing.
        try? FileManager.default.createDirectory(atPath: directory, withIntermediateDirectories: true)
        return directory + "/com.ginsu.killcontrol.plist"
    }()

    // The keys match version 1's settings, so upgrading keeps them.
    @Published(key: "isEnabled", registry: registry) var isEnabled = true

    // App switcher
    @Published(key: "swipeDownToKillAll", registry: registry) var swipeDownKillsAll = true
    @Published(key: "askBeforeKilling", registry: registry) var asksBeforeKilling = false

    // Device lock
    @Published(key: "killAfterLock", registry: registry) var killsAfterLock = false
    @Published(key: "killAfterForcedlLock", registry: registry) var needsLockButton = false
    @Published(key: "hasGracePeriod", registry: registry) var hasGracePeriod = false
    @Published(key: "killLockGracePeriod", registry: registry) var gracePeriod = 10.0
    @Published(key: "killLockGracePeriodTimeMeasurement", registry: registry) var gracePeriodUnit = 1
    @Published(key: "onlyKillChosenWhenLocked", registry: registry) var onlyKillsChosenWhenLocked = false
    @Published(key: "onlyKillTheseWhenLocked", registry: registry) var chosenWhenLocked: [String] = []

    // Rules
    @Published(key: "killOnAppLaunch", registry: registry) var isKillRuleEnabled = false
    @Published(key: "whenThisAppOpensOne", registry: registry) var killRuleTrigger = ""
    @Published(key: "killTheseAppsOne", registry: registry) var killRuleTargets: [String] = []
    @Published(key: "openOnAppLaunch", registry: registry) var isOpenRuleEnabled = false
    @Published(key: "whenThisAppOpensTwo", registry: registry) var openRuleTrigger = ""
    @Published(key: "openTheseAppsTwo", registry: registry) var openRuleTargets: [String] = []

    // Whitelist
    @Published(key: "whitelistApps", registry: registry) var whitelist: [String] = []
    @Published(key: "excludeMediaApps", registry: registry) var excludesNowPlaying = true
    @Published(key: "preventSwipe", registry: registry) var preventsSwipe = false
    @Published(key: "useWhiteListGesture", registry: registry) var usesWhitelistGesture = true
    @Published(key: "whiteListShortcut", registry: registry) var whitelistTouches = 1
}
