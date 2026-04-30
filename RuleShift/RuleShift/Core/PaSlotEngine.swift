//
//  PaSlotEngine.swift
//  RuleShift
//

import Foundation

struct PaSlotSpinOutcome {
    let reels: [PaCardKind]
    let payout: Int
    let summary: String
    let creditsAfterSpin: Int
}

final class PaSlotEngine {
    private(set) var credits: Int
    private(set) var spinCount: Int = 0
    private let deck: [PaCardKind]

    init(startingCredits: Int = 120) {
        self.credits = startingCredits
        self.deck = PaCardKind.forgeFreshDeck()
    }

    func spin() -> PaSlotSpinOutcome {
        spinCount += 1

        let reels = (0..<3).compactMap { _ in deck.randomElement() }
        let payout = score(for: reels)
        credits += payout

        return PaSlotSpinOutcome(
            reels: reels,
            payout: payout,
            summary: summary(for: reels, payout: payout),
            creditsAfterSpin: credits
        )
    }

    private func score(for reels: [PaCardKind]) -> Int {
        guard reels.count == 3 else { return 0 }

        let pips = reels.map(\.pipCount)
        let suits = reels.map(\.emblem)
        let sorted = pips.sorted()
        let isFlush = Set(suits).count == 1
        let isTriple = Set(pips).count == 1
        let isStraight = sorted[0] + 1 == sorted[1] && sorted[1] + 1 == sorted[2]
        let pairCount = Dictionary(grouping: pips, by: { $0 }).values.filter { $0.count == 2 }.count
        let faceCount = pips.filter { [1, 11, 12, 13].contains($0) }.count

        if isTriple && isFlush { return 120 }
        if isStraight && isFlush { return 80 }
        if isTriple { return 50 }
        if isFlush { return 32 }
        if isStraight { return 24 }
        if pairCount == 1 { return 14 }
        if faceCount >= 2 { return 8 }
        if suits.allSatisfy({ $0.scorchedFlag }) { return 6 }
        return -10
    }

    private func summary(for reels: [PaCardKind], payout: Int) -> String {
        guard reels.count == 3 else { return "Spin error" }

        let pips = reels.map(\.pipCount)
        let suits = reels.map(\.emblem)
        let sorted = pips.sorted()
        let isFlush = Set(suits).count == 1
        let isTriple = Set(pips).count == 1
        let isStraight = sorted[0] + 1 == sorted[1] && sorted[1] + 1 == sorted[2]
        let pairCount = Dictionary(grouping: pips, by: { $0 }).values.filter { $0.count == 2 }.count
        let faceCount = pips.filter { [1, 11, 12, 13].contains($0) }.count

        if isTriple && isFlush { return "Royal Echo! +\(payout)" }
        if isStraight && isFlush { return "Straight Flush! +\(payout)" }
        if isTriple { return "Triple Match! +\(payout)" }
        if isFlush { return "Suit Sweep! +\(payout)" }
        if isStraight { return "Sequence! +\(payout)" }
        if pairCount == 1 { return "One Pair! +\(payout)" }
        if faceCount >= 2 { return "Face Cards! +\(payout)" }
        if suits.allSatisfy({ $0.scorchedFlag }) { return "Red Heat! +\(payout)" }
        return "Cold spin \(payout)"
    }
}
