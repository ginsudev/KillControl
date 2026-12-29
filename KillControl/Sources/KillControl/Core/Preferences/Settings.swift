//
//  Settings.swift
//  KillControl
//

import Foundation

/// The keys match version 1's settings, so upgrading keeps them.
struct Settings {
    static let whitelistKey = "whitelistApps"

    let isEnabled: Bool
    let lock: Lock
    /// Apps to kill when another opens.
    let killRule: LaunchRule?
    /// Apps to open in the background when another opens.
    let openRule: LaunchRule?
    var whitelist: Set<String>
    let excludesNowPlaying: Bool
    /// How many fingers to hold on a card to whitelist its app, or nil if that's off.
    let whitelistTouches: Int?
    let preventsSwipe: Bool
    let swipeDownKillsAll: Bool
    let asksBeforeKilling: Bool

    init(withDictionary dict: [String: Any]) {
        func value<T>(_ key: String, _ defaultValue: T) -> T {
            dict[key] as? T ?? defaultValue
        }

        func rule(isEnabled: String, trigger: String, targets: String) -> LaunchRule? {
            let rule = LaunchRule(trigger: value(trigger, ""), targets: Set(value(targets, [String]())))
            guard value(isEnabled, false), !rule.trigger.isEmpty, !rule.targets.isEmpty else { return nil }
            return rule
        }

        isEnabled = value("isEnabled", true)

        let unit = GracePeriodUnit(rawValue: value("killLockGracePeriodTimeMeasurement", 1)) ?? .seconds
        lock = .init(
            isEnabled: value("killAfterLock", false),
            needsLockButton: value("killAfterForcedlLock", false),
            gracePeriod: value("hasGracePeriod", false) ? value("killLockGracePeriod", 10.0) * unit.seconds : 0,
            chosenApps: value("onlyKillChosenWhenLocked", false)
                ? Set(value("onlyKillTheseWhenLocked", [String]()))
                : nil
        )

        killRule = rule(isEnabled: "killOnAppLaunch", trigger: "whenThisAppOpensOne", targets: "killTheseAppsOne")
        openRule = rule(isEnabled: "openOnAppLaunch", trigger: "whenThisAppOpensTwo", targets: "openTheseAppsTwo")

        whitelist = Set(value(Self.whitelistKey, [String]()))
        excludesNowPlaying = value("excludeMediaApps", true)
        // Typed, as `value` would otherwise return an optional and ignore the default.
        let touches: Int = value("whiteListShortcut", 1)
        whitelistTouches = value("useWhiteListGesture", true) ? touches : nil
        preventsSwipe = value("preventSwipe", false)
        swipeDownKillsAll = value("swipeDownToKillAll", true)
        asksBeforeKilling = value("askBeforeKilling", false)
    }
}

extension Settings {
    struct Lock {
        let isEnabled: Bool
        /// Whether to leave apps alone when the device locks by itself.
        let needsLockButton: Bool
        let gracePeriod: TimeInterval
        /// The only apps to kill, or nil for all of them.
        let chosenApps: Set<String>?
    }

    struct LaunchRule {
        let trigger: String
        let targets: Set<String>
    }

    private enum GracePeriodUnit: Int {
        case seconds = 1
        case minutes = 2
        case hours = 3

        var seconds: TimeInterval {
            switch self {
            case .seconds: return 1
            case .minutes: return 60
            case .hours: return 60 * 60
            }
        }
    }
}
