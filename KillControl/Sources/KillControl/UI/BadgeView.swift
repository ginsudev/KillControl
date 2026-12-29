//
//  BadgeView.swift
//  KillControl
//

import UIKit

/// The icon after a protected app's name. It's next to the label, not inside it, because labels clip on iOS 18.
final class BadgeView: UIImageView {
    private(set) weak var label: UILabel?

    var protection: Protection? {
        didSet {
            guard protection != oldValue else { return }
            image = protection.flatMap { UIImage(systemName: $0.symbolName) }
        }
    }

    init(after label: UILabel, in header: UIView) {
        self.label = label
        super.init(frame: .zero)
        contentMode = .scaleAspectFit
        tintColor = .white
        translatesAutoresizingMaskIntoConstraints = false
        header.addSubview(self)
        NSLayoutConstraint.activate([
            leadingAnchor.constraint(equalTo: label.trailingAnchor, constant: 6),
            centerYAnchor.constraint(equalTo: label.centerYAnchor),
            heightAnchor.constraint(equalTo: label.heightAnchor, multiplier: 0.8),
            widthAnchor.constraint(equalTo: heightAnchor)
        ])
        matchAlpha()
    }

    func matchAlpha() {
        alpha = label?.alpha ?? 0
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

private extension Protection {
    var symbolName: String {
        switch self {
        case .nowPlaying: return "music.note"
        case .whitelisted: return "lock.fill"
        }
    }
}
