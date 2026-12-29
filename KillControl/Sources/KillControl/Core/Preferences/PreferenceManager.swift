//
//  PreferenceManager.swift
//  KillControl
//

import Comet
import Foundation
import GSCore

final class PreferenceManager {
    static let shared = PreferenceManager()

    private static let path = "/var/mobile/Library/Preferences/com.ginsu.killcontrol.plist".rootify

    private(set) var settings = Settings(withDictionary: [:])

    private init() { }

    func loadSettings() {
        settings = .init(withDictionary: URL(fileURLWithPath: Self.path).plistDict())
    }

    /// Adds an app to the whitelist, or removes it, and saves the change.
    func toggleWhitelisted(_ identifier: String) {
        settings.whitelist.formSymmetricDifference([identifier])
        try? Preferences.setValue(settings.whitelist.sorted(), key: Settings.whitelistKey, registry: Self.path)
    }
}
