//
//  PaCardKind.swift
//  RuleShift
//

import UIKit

enum PaSuitEmblem: Int, CaseIterable {
    case sableSpade = 0
    case crimsonHeart = 1
    case verdantClub = 2
    case azureDiamond = 3

    var filamentKey: String {
        switch self {
        case .sableSpade: return "spade"
        case .crimsonHeart: return "heart"
        case .verdantClub: return "club"
        case .azureDiamond: return "diamond"
        }
    }

    var scorchedFlag: Bool {
        self == .crimsonHeart || self == .azureDiamond
    }

    var glyphLetter: String {
        switch self {
        case .sableSpade: return "\u{2660}"
        case .crimsonHeart: return "\u{2665}"
        case .verdantClub: return "\u{2663}"
        case .azureDiamond: return "\u{2666}"
        }
    }

    var ribbonTint: UIColor {
        scorchedFlag ? PaPaletteVault.emberGlow : PaPaletteVault.lacqueredNight
    }
}

struct PaCardKind: Equatable, Hashable {
    let pipCount: Int
    let emblem: PaSuitEmblem

    var sigilKey: String {
        return "rsp_\(emblem.filamentKey)_\(pipCount)"
    }

    var pipLabel: String {
        switch pipCount {
        case 1: return "A"
        case 11: return "J"
        case 12: return "Q"
        case 13: return "K"
        default: return "\(pipCount)"
        }
    }

    static func forgeFreshDeck() -> [PaCardKind] {
        var heap: [PaCardKind] = []
        for emblem in PaSuitEmblem.allCases {
            for pip in 1...13 {
                heap.append(PaCardKind(pipCount: pip, emblem: emblem))
            }
        }
        return heap
    }
}
