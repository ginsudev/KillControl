//
//  Bundle+KillControl.swift
//  KillControlPrefs
//

import Foundation
import GSCore

extension Bundle {
    static var killControl: Bundle {
        Bundle(path: "/Library/PreferenceBundles/KillControlPrefs.bundle/".rootify)!
    }
}
