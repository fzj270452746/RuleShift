//
//  PaNavigationFrame.swift
//  RuleShift
//

import UIKit

final class PaNavigationFrame: UINavigationController {
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        if UIDevice.current.userInterfaceIdiom == .pad {
            return .all
        }
        return .portrait
    }
    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }
}
