//
//  WhitelistGestureRecognizer.swift
//  KillControl
//

import KillControlC
import UIKit

/// Whitelists an app when its card is held.
final class WhitelistGestureRecognizer: UILongPressGestureRecognizer {
    init(touches: Int) {
        super.init(target: nil, action: nil)
        minimumPressDuration = 1
        numberOfTouchesRequired = touches
        addTarget(self, action: #selector(stateDidChange))
    }

    /// The card's own recognisers begin as soon as it's touched, which would stop this one.
    override func canBePrevented(by preventingGestureRecognizer: UIGestureRecognizer) -> Bool {
        false
    }

    @objc private func stateDidChange() {
        guard state == .began,
              let card = view as? SBFluidSwitcherItemContainer,
              let identifier = card.appLayout?.allItems()?.first?.bundleIdentifier
        else { return }
        ToggleWhitelistUseCase()(identifier)
    }
}
