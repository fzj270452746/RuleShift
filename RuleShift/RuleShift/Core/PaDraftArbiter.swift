//
//  PaDraftArbiter.swift
//  RuleShift
//

import Foundation

struct PaArbiterVerdict {
    let legitFlag: Bool
    let breachTag: String?
}

enum PaDraftArbiter {
    static func judge(attempt target: PaCardKind,
                      anchor prior: PaCardKind,
                      edicts: [PaRuleEdict]) -> PaArbiterVerdict {
        for edict in edicts {
            switch edict.flavor {
            case .ascendingPip:
                let expected = prior.pipCount == 13 ? 1 : prior.pipCount + 1
                if target.pipCount != expected {
                    return PaArbiterVerdict(legitFlag: false, breachTag: "Pip is not +1")
                }
            case .descendingPip:
                let expected = prior.pipCount == 1 ? 13 : prior.pipCount - 1
                if target.pipCount != expected {
                    return PaArbiterVerdict(legitFlag: false, breachTag: "Pip is not -1")
                }
            case .alternateHue:
                if target.emblem.scorchedFlag == prior.emblem.scorchedFlag {
                    return PaArbiterVerdict(legitFlag: false, breachTag: "Hue did not alternate")
                }
            case .mirroredSuit:
                if target.emblem != prior.emblem {
                    return PaArbiterVerdict(legitFlag: false, breachTag: "Suit mismatch")
                }
            case .banishedK:
                if target.pipCount == 13 {
                    return PaArbiterVerdict(legitFlag: false, breachTag: "King is forbidden")
                }
            case .banishedRepeatSuit:
                if target.emblem == prior.emblem {
                    return PaArbiterVerdict(legitFlag: false, breachTag: "Same suit forbidden")
                }
            }
        }
        return PaArbiterVerdict(legitFlag: true, breachTag: nil)
    }
}
