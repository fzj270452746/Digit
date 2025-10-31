//
//  UIViewAnimationExtensions.swift
//  Digit
//
//  Created by Zhao on 2025/10/28.
//

import UIKit

// MARK: - Animation Extensions
extension UIView {
    
    func applyPulseAnimation() {
        let pulseAnimation = CABasicAnimation(keyPath: "transform.scale")
        pulseAnimation.duration = 0.6
        pulseAnimation.fromValue = 1.0
        pulseAnimation.toValue = 1.1
        pulseAnimation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        pulseAnimation.autoreverses = true
        pulseAnimation.repeatCount = .infinity
        layer.add(pulseAnimation, forKey: "pulse")
    }
    
    func removePulseAnimation() {
        layer.removeAnimation(forKey: "pulse")
    }
    
    func applyShakeAnimation() {
        let shakeAnimation = CAKeyframeAnimation(keyPath: "transform.translation.x")
        shakeAnimation.timingFunction = CAMediaTimingFunction(name: .linear)
        shakeAnimation.duration = 0.5
        shakeAnimation.values = [-10, 10, -8, 8, -5, 5, 0]
        layer.add(shakeAnimation, forKey: "shake")
    }
    
    func applyBounceAnimation(completion: (() -> Void)? = nil) {
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.5, initialSpringVelocity: 0.8, options: .curveEaseInOut, animations: {
            self.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }) { _ in
            UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseOut, animations: {
                self.transform = .identity
            }) { _ in
                completion?()
            }
        }
    }
    
    func applyFadeInAnimation(duration: TimeInterval = 0.5, delay: TimeInterval = 0) {
        alpha = 0
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseIn, animations: {
            self.alpha = 1
        })
    }
    
    func applySlideInAnimation(from direction: SlideDirection, duration: TimeInterval = 0.5) {
        let screenWidth = UIScreen.main.bounds.width
        let screenHeight = UIScreen.main.bounds.height
        
        var translation: CGAffineTransform
        
        switch direction {
        case .left:
            translation = CGAffineTransform(translationX: -screenWidth, y: 0)
        case .right:
            translation = CGAffineTransform(translationX: screenWidth, y: 0)
        case .top:
            translation = CGAffineTransform(translationX: 0, y: -screenHeight)
        case .bottom:
            translation = CGAffineTransform(translationX: 0, y: screenHeight)
        }
        
        transform = translation
        
        UIView.animate(withDuration: duration, delay: 0, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5, options: .curveEaseOut, animations: {
            self.transform = .identity
        })
    }
    
    func applyRotationAnimation(duration: TimeInterval = 0.5) {
        UIView.animate(withDuration: duration, animations: {
            self.transform = CGAffineTransform(rotationAngle: .pi * 2)
        }) { _ in
            self.transform = .identity
        }
    }
    
    func applyShadowEffect(color: UIColor = .black, opacity: Float = 0.3, offset: CGSize = CGSize(width: 0, height: 4), radius: CGFloat = 6) {
        layer.shadowColor = color.cgColor
        layer.shadowOpacity = opacity
        layer.shadowOffset = offset
        layer.shadowRadius = radius
        layer.masksToBounds = false
    }
}

// MARK: - Slide Direction Enum
enum SlideDirection {
    case left
    case right
    case top
    case bottom
}

// MARK: - Color Extensions
extension UIColor {
    static var mahjongPrimaryColor: UIColor {
        return UIColor(red: 0.2, green: 0.6, blue: 0.8, alpha: 1.0)
    }
    
    static var mahjongSecondaryColor: UIColor {
        return UIColor(red: 0.8, green: 0.4, blue: 0.6, alpha: 1.0)
    }
    
    static var mahjongAccentColor: UIColor {
        return UIColor(red: 1.0, green: 0.7, blue: 0.3, alpha: 1.0)
    }
    
    static var mahjongSuccessColor: UIColor {
        return UIColor(red: 0.3, green: 0.8, blue: 0.5, alpha: 1.0)
    }
    
    static var mahjongErrorColor: UIColor {
        return UIColor(red: 0.9, green: 0.3, blue: 0.3, alpha: 1.0)
    }
}

