//
//  BadgeManager.swift
//  KillControl
//

import KillControlC
import UIKit

/// Shows which apps are protected, next to their names in the app switcher.
final class BadgeManager {
    static let shared = BadgeManager()

    private let headers = NSHashTable<SBFluidSwitcherItemContainerHeaderView>.weakObjects()

    private init() { }

    func layout(in header: SBFluidSwitcherItemContainerHeaderView) {
        headers.add(header)

        var badges = badges(in: header)
        for case let label as UILabel in header.subviews {
            let item = header.titleItems?.first { $0.titleText == label.text }
            guard let protection = item?.displayItem?.bundleIdentifier.flatMap(ProtectionResolver.resolve) else { continue }
            // Labels are reused, so this can be the badge of another app.
            let index = badges.firstIndex { $0.label === label }
            let badge = index.map { badges.remove(at: $0) } ?? BadgeView(after: label, in: header)
            badge.protection = protection
            badge.matchAlpha()
        }
        badges.forEach { $0.removeFromSuperview() }
    }

    func updateAlpha(in header: SBFluidSwitcherItemContainerHeaderView) {
        badges(in: header).forEach { $0.matchAlpha() }
    }

    func refresh() {
        headers.allObjects.forEach { $0.setNeedsLayout() }
    }

    private func badges(in header: UIView) -> [BadgeView] {
        header.subviews.compactMap { $0 as? BadgeView }
    }
}
