//
//  BehaviourView.ViewModel.swift
//  KillControlPrefs
//

import Foundation

extension BehaviourView {
    /// Raw values match `Settings.GracePeriodUnit` in the tweak.
    enum GracePeriodUnit: Int, CaseIterable {
        case seconds = 1
        case minutes = 2
        case hours = 3

        var title: String {
            switch self {
            case .seconds: return Copy.seconds
            case .minutes: return Copy.minutes
            case .hours: return Copy.hours
            }
        }
    }
}
