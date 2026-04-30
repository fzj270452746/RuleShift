//
//  PaRuleEdict.swift
//  RuleShift
//

import UIKit

enum PaEdictFlavor: Int, CaseIterable {
    case ascendingPip
    case descendingPip
    case alternateHue
    case mirroredSuit
    case banishedK
    case banishedRepeatSuit

    var briefingTitle: String {
        switch self {
        case .ascendingPip:       return "Pip +1"
        case .descendingPip:      return "Pip -1"
        case .alternateHue:       return "Alternate Hue"
        case .mirroredSuit:       return "Same Suit"
        case .banishedK:          return "No King"
        case .banishedRepeatSuit: return "Shift Suit"
        }
    }

    var briefingWhisper: String {
        switch self {
        case .ascendingPip:       return "Next pip must equal previous +1."
        case .descendingPip:      return "Next pip must equal previous -1."
        case .alternateHue:       return "Red and black must alternate."
        case .mirroredSuit:       return "Must share suit with prior card."
        case .banishedK:          return "You may not play any King."
        case .banishedRepeatSuit: return "Two same suits in a row forbidden."
        }
    }

    var limitKindFlag: Bool {
        self == .banishedK || self == .banishedRepeatSuit
    }

    var chromaticLaminate: UIColor {
        switch self {
        case .ascendingPip:       return PaPaletteVault.citrineSpark
        case .descendingPip:      return PaPaletteVault.violetHush
        case .alternateHue:       return PaPaletteVault.emberGlow
        case .mirroredSuit:       return PaPaletteVault.tealTidal
        case .banishedK:          return PaPaletteVault.magentaPulse
        case .banishedRepeatSuit: return PaPaletteVault.cobaltShade
        }
    }
}

struct PaRuleEdict: Equatable {
    let quillStamp: UUID
    let flavor: PaEdictFlavor
    var tenureLeft: Int

    static func mintFresh(_ flavor: PaEdictFlavor, tenure: Int = 3) -> PaRuleEdict {
        PaRuleEdict(quillStamp: UUID(), flavor: flavor, tenureLeft: tenure)
    }
}
