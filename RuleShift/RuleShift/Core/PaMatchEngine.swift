//
//  PaMatchEngine.swift
//  RuleShift
//

import Foundation

enum PaRoundOutcome {
    case pending
    case victory
    case defeat
}

enum PaMatchMode: String, CaseIterable {
    case classic
    case sprint
    case endless

    var titleText: String {
        switch self {
        case .classic: return "Classic"
        case .sprint: return "Sprint"
        case .endless: return "Endless"
        }
    }

    var handCapacity: Int {
        switch self {
        case .classic, .endless: return 6
        case .sprint: return 5
        }
    }

    var startingLives: Int {
        switch self {
        case .classic, .endless: return 3
        case .sprint: return 2
        }
    }

    var scoreTarget: Int? {
        switch self {
        case .classic: return 100
        case .sprint: return 45
        case .endless: return nil
        }
    }

    var previewSeconds: Int {
        switch self {
        case .classic, .endless: return 3
        case .sprint: return 2
        }
    }

    var maxEdicts: Int { 3 }
}

protocol PaEngineListener: AnyObject {
    func engineDidMutate(_ engine: PaMatchEngine)
    func engineAnnouncedBreach(_ engine: PaMatchEngine, breach: String)
    func engineAnnouncedCombo(_ engine: PaMatchEngine, count: Int, gained: Int)
    func engineDidConclude(_ engine: PaMatchEngine, outcome: PaRoundOutcome, finalScore: Int)
    func engineDidPresentEdicts(_ engine: PaMatchEngine)
}

final class PaMatchEngine {

    // MARK: Public state
    let mode: PaMatchMode
    private(set) var handReserve: [PaCardKind] = []
    private(set) var anchorCard: PaCardKind?
    private(set) var playedSequence: [PaCardKind] = []
    private(set) var activeEdicts: [PaRuleEdict] = []
    private(set) var tallyScore: Int = 0
    private(set) var comboCount: Int = 0
    private(set) var livesLeft: Int = 3
    private(set) var roundIndex: Int = 0
    private(set) var outcome: PaRoundOutcome = .pending
    private(set) var brieflyVisibleEdicts: Bool = false

    weak var listener: PaEngineListener?

    // MARK: Config
    private var drawPile: [PaCardKind] = []

    var handCapacity: Int { mode.handCapacity }
    var scoreTarget: Int? { mode.scoreTarget }
    var maxEdicts: Int { mode.maxEdicts }
    var previewSeconds: Int { mode.previewSeconds }

    init(mode: PaMatchMode = .classic) {
        self.mode = mode
    }

    // MARK: Lifecycle
    func ignite() {
        drawPile = PaCardKind.forgeFreshDeck().shuffled()
        handReserve = []
        playedSequence = []
        activeEdicts = []
        tallyScore = 0
        comboCount = 0
        livesLeft = mode.startingLives
        roundIndex = 0
        outcome = .pending
        anchorCard = drawPile.popLast()
        if let seed = anchorCard { playedSequence = [seed] }
        commenceRound()
    }

    // MARK: Round orchestration
    func commenceRound() {
        guard outcome == .pending else { return }
        roundIndex += 1
        // decay edicts
        var surviving: [PaRuleEdict] = []
        for var edict in activeEdicts {
            edict.tenureLeft -= 1
            if edict.tenureLeft > 0 { surviving.append(edict) }
        }
        activeEdicts = surviving
        appendFreshEdict()
        while activeEdicts.count > maxEdicts {
            activeEdicts.removeFirst()
        }
        replenishHand()
        brieflyVisibleEdicts = true
        listener?.engineDidPresentEdicts(self)
    }

    private func appendFreshEdict() {
        let presentFlavors = Set(activeEdicts.map { $0.flavor })
        let reserve = PaEdictFlavor.allCases.filter { !presentFlavors.contains($0) }
        if let pick = reserve.randomElement() {
            activeEdicts.append(.mintFresh(pick, tenure: 3))
        }
    }

    func dismissEdictBriefing() {
        brieflyVisibleEdicts = false
        listener?.engineDidMutate(self)
    }

    func replenishHand() {
        while handReserve.count < handCapacity {
            if drawPile.isEmpty {
                drawPile = PaCardKind.forgeFreshDeck().shuffled()
            }
            if let card = drawPile.popLast() {
                handReserve.append(card)
            }
        }
    }

    // MARK: Play
    @discardableResult
    func attemptPlay(_ card: PaCardKind) -> Bool {
        guard outcome == .pending, let prior = anchorCard else { return false }
        let verdict = PaDraftArbiter.judge(attempt: card, anchor: prior, edicts: activeEdicts)
        if verdict.legitFlag {
            if let idx = handReserve.firstIndex(of: card) { handReserve.remove(at: idx) }
            anchorCard = card
            playedSequence.append(card)
            comboCount += 1
            let gained = max(1, comboCount) * max(1, activeEdicts.count)
            tallyScore += gained
            listener?.engineAnnouncedCombo(self, count: comboCount, gained: gained)
            if comboCount >= 3 {
                appendFreshEdict()
                while activeEdicts.count > maxEdicts {
                    activeEdicts.removeFirst()
                }
            }
            if let scoreTarget, tallyScore >= scoreTarget {
                outcome = .victory
                listener?.engineDidConclude(self, outcome: .victory, finalScore: tallyScore)
                return true
            }
            listener?.engineDidMutate(self)
            return true
        } else {
            livesLeft -= 1
            comboCount = 0
            if !activeEdicts.isEmpty {
                let strikeIdx = Int.random(in: 0..<activeEdicts.count)
                activeEdicts.remove(at: strikeIdx)
            }
            listener?.engineAnnouncedBreach(self, breach: verdict.breachTag ?? "Breach")
            if livesLeft <= 0 {
                outcome = .defeat
                listener?.engineDidConclude(self, outcome: .defeat, finalScore: tallyScore)
            } else {
                commenceRound()
            }
            return false
        }
    }

    func stopAndLockRound() {
        guard outcome == .pending else { return }
        comboCount = 0
        commenceRound()
    }
}
