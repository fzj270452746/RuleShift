//
//  PaVaultKeeper.swift
//  RuleShift
//

import Foundation

final class PaVaultKeeper {
    static let shared = PaVaultKeeper()
    private init() {}

    private enum Slot {
        static let topTally = "pa.vault.topTally"
        static let endlessBestRound = "pa.vault.endlessBestRound"
        static let slotBestTally = "pa.vault.slotBestTally"
        static let selectedMode = "pa.vault.selectedMode"
        static let hapticFlag = "pa.vault.hapticFlag"
        static let soundFlag = "pa.vault.soundFlag"
        static let tutorialSeen = "pa.vault.tutorialSeen"
    }

    private let drawer = UserDefaults.standard

    var topTally: Int {
        get { drawer.integer(forKey: Slot.topTally) }
        set { drawer.set(newValue, forKey: Slot.topTally) }
    }

    var selectedMode: PaMatchMode {
        get {
            guard let raw = drawer.string(forKey: Slot.selectedMode),
                  let mode = PaMatchMode(rawValue: raw) else {
                return .classic
            }
            return mode
        }
        set { drawer.set(newValue.rawValue, forKey: Slot.selectedMode) }
    }

    var endlessBestRound: Int {
        get { drawer.integer(forKey: Slot.endlessBestRound) }
        set { drawer.set(newValue, forKey: Slot.endlessBestRound) }
    }

    var slotBestTally: Int {
        get { drawer.integer(forKey: Slot.slotBestTally) }
        set { drawer.set(newValue, forKey: Slot.slotBestTally) }
    }

    var hapticFlag: Bool {
        get {
            if drawer.object(forKey: Slot.hapticFlag) == nil { return true }
            return drawer.bool(forKey: Slot.hapticFlag)
        }
        set { drawer.set(newValue, forKey: Slot.hapticFlag) }
    }

    var soundFlag: Bool {
        get {
            if drawer.object(forKey: Slot.soundFlag) == nil { return true }
            return drawer.bool(forKey: Slot.soundFlag)
        }
        set { drawer.set(newValue, forKey: Slot.soundFlag) }
    }

    var tutorialSeen: Bool {
        get { drawer.bool(forKey: Slot.tutorialSeen) }
        set { drawer.set(newValue, forKey: Slot.tutorialSeen) }
    }

    func topTally(for mode: PaMatchMode) -> Int {
        let key = tallyKey(for: mode)
        if drawer.object(forKey: key) == nil, mode == .classic {
            return topTally
        }
        return drawer.integer(forKey: key)
    }

    func registerTally(_ value: Int, for mode: PaMatchMode) {
        if value > topTally(for: mode) {
            drawer.set(value, forKey: tallyKey(for: mode))
        }
        if value > topTally {
            topTally = value
        }
    }

    func registerEndlessRound(_ value: Int) {
        if value > endlessBestRound {
            endlessBestRound = value
        }
    }

    func registerSlotTally(_ value: Int) {
        if value > slotBestTally {
            slotBestTally = value
        }
    }

    func resetAllTallies() {
        topTally = 0
        endlessBestRound = 0
        slotBestTally = 0
        for mode in PaMatchMode.allCases {
            drawer.set(0, forKey: tallyKey(for: mode))
        }
    }

    private func tallyKey(for mode: PaMatchMode) -> String {
        "pa.vault.topTally.\(mode.rawValue)"
    }
}
