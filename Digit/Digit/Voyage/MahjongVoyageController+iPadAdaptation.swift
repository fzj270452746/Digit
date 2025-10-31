//
//  MahjongVoyageController+iPadAdaptation.swift
//  Digit
//
//  Created by Zhao on 2025/10/28.
//

import UIKit

extension MahjongVoyageController {
    
    func adjustLayoutForDeviceType() {
        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
        
        if isIPad {
            applyIPadOptimizations()
        } else {
            applyIPhoneOptimizations()
        }
    }
    
    func applyIPadOptimizations() {
        titleLabelContainer.font = UIFont.boldSystemFont(ofSize: 48)
        scoreLabelDisplay.font = UIFont.systemFont(ofSize: 28, weight: .semibold)
        roundProgressLabel.font = UIFont.systemFont(ofSize: 28, weight: .semibold)
        
        mahjongTileStackView.spacing = 16
        numericSelectionStackView.spacing = 15
        
        updateMahjongTileConstraintsForIPad()
    }
    
    func applyIPhoneOptimizations() {
        titleLabelContainer.font = UIFont.boldSystemFont(ofSize: 32)
        scoreLabelDisplay.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        roundProgressLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
    }
    
    func updateMahjongTileConstraintsForIPad() {
        mahjongTileStackView.constraints.forEach { constraint in
            if constraint.firstAttribute == .height {
                constraint.constant = 180
            }
        }
        
        numericSelectionStackView.constraints.forEach { constraint in
            if constraint.firstAttribute == .height {
                constraint.constant = 250
            }
        }
    }
    
    override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        super.viewWillTransition(to: size, with: coordinator)
        
        coordinator.animate(alongsideTransition: { [weak self] _ in
            self?.adjustLayoutForDeviceType()
            self?.view.layoutIfNeeded()
        })
    }
}

// MARK: - Device Detection Extension
extension UIViewController {
    var isIPadDevice: Bool {
        return UIDevice.current.userInterfaceIdiom == .pad
    }
    
    var isLandscapeOrientation: Bool {
        return UIScreen.main.bounds.width > UIScreen.main.bounds.height
    }
}

