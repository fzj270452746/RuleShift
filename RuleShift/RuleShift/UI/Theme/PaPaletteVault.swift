//
//  PaPaletteVault.swift
//  RuleShift
//

import UIKit

enum PaPaletteVault {
    static let obsidianBackdrop  = UIColor(red: 0.06, green: 0.04, blue: 0.16, alpha: 1.0)
    static let twilightCurtain   = UIColor(red: 0.11, green: 0.07, blue: 0.25, alpha: 1.0)
    static let lacqueredNight    = UIColor(red: 0.03, green: 0.03, blue: 0.10, alpha: 1.0)
    static let parchmentCard     = UIColor(red: 0.98, green: 0.97, blue: 0.93, alpha: 1.0)
    static let emberGlow         = UIColor(red: 0.98, green: 0.36, blue: 0.45, alpha: 1.0)
    static let citrineSpark      = UIColor(red: 1.00, green: 0.79, blue: 0.25, alpha: 1.0)
    static let tealTidal         = UIColor(red: 0.20, green: 0.78, blue: 0.74, alpha: 1.0)
    static let violetHush        = UIColor(red: 0.62, green: 0.36, blue: 0.98, alpha: 1.0)
    static let cobaltShade       = UIColor(red: 0.24, green: 0.52, blue: 0.96, alpha: 1.0)
    static let magentaPulse      = UIColor(red: 0.96, green: 0.28, blue: 0.78, alpha: 1.0)
    static let jadeWhisper       = UIColor(red: 0.36, green: 0.86, blue: 0.52, alpha: 1.0)
    static let milkyParch        = UIColor(red: 0.96, green: 0.96, blue: 1.00, alpha: 1.0)
    static let fadedMist         = UIColor(red: 0.80, green: 0.78, blue: 0.92, alpha: 1.0)

    static func gradientPanels() -> [CGColor] {
        [obsidianBackdrop.cgColor, twilightCurtain.cgColor]
    }

    static func accentGradient() -> [CGColor] {
        [violetHush.cgColor, cobaltShade.cgColor]
    }

    static func warningGradient() -> [CGColor] {
        [emberGlow.cgColor, magentaPulse.cgColor]
    }

    static func goldGradient() -> [CGColor] {
        [citrineSpark.cgColor, emberGlow.cgColor]
    }
}

enum PaTypographyLoom {
    static func headerFont(_ size: CGFloat) -> UIFont {
        UIFont.systemFont(ofSize: size, weight: .heavy)
    }
    static func bodyFont(_ size: CGFloat) -> UIFont {
        UIFont.systemFont(ofSize: size, weight: .medium)
    }
    static func roundedFont(_ size: CGFloat, weight: UIFont.Weight = .bold) -> UIFont {
        if let descriptor = UIFont.systemFont(ofSize: size, weight: weight).fontDescriptor.withDesign(.rounded) {
            return UIFont(descriptor: descriptor, size: size)
        }
        return UIFont.systemFont(ofSize: size, weight: weight)
    }
}

enum PaMetricCodex {
    static var screenShortest: CGFloat {
        min(UIScreen.main.bounds.width, UIScreen.main.bounds.height)
    }
    static var isCompactSlate: Bool {
        screenShortest < 400
    }
    static func scale(_ value: CGFloat) -> CGFloat {
        let base: CGFloat = 390
        let factor = max(0.85, min(1.35, screenShortest / base))
        return value * factor
    }
}

extension PaMatchMode {
    var summaryTitleText: String {
        switch self {
        case .classic: return "Balanced Run"
        case .sprint: return "Fast Pressure"
        case .endless: return "Survival Climb"
        }
    }

    var summaryBodyText: String {
        switch self {
        case .classic:
            return "6 cards, 3 lives, target 100. The full RuleShift rhythm."
        case .sprint:
            return "5 cards, 2 lives, target 45. Read fast and bank early."
        case .endless:
            return "No target score. Push for the best score and the deepest round."
        }
    }

    var accentColor: UIColor {
        switch self {
        case .classic: return PaPaletteVault.citrineSpark
        case .sprint: return PaPaletteVault.emberGlow
        case .endless: return PaPaletteVault.tealTidal
        }
    }

    var accentGradient: [CGColor] {
        switch self {
        case .classic:
            return [PaPaletteVault.citrineSpark.cgColor, PaPaletteVault.emberGlow.cgColor]
        case .sprint:
            return [PaPaletteVault.emberGlow.cgColor, PaPaletteVault.magentaPulse.cgColor]
        case .endless:
            return [PaPaletteVault.tealTidal.cgColor, PaPaletteVault.cobaltShade.cgColor]
        }
    }
}
