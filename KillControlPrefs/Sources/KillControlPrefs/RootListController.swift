//
//  RootListController.swift
//  KillControlPrefs
//

import Comet
import SwiftUI

class RootListController: CMViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setup(content: RootView())
        self.title = nil
        self.navigationItem.largeTitleDisplayMode = .never
    }
}
