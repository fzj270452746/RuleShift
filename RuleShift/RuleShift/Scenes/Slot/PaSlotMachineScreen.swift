//
//  PaSlotMachineScreen.swift
//  RuleShift
//

import UIKit

final class PaSlotMachineScreen: UIViewController {

    private let backdrop = PaGradientBackdrop()
    private let engine = PaSlotEngine()
    private let deck = PaCardKind.forgeFreshDeck()

    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let creditsLabel = UILabel()
    private let bestLabel = UILabel()
    private let resultLabel = UILabel()
    private let reelStack = UIStackView()
    private let spinButton = PaLuminousKnob(caption: "Spin Reels", flavor: .primary)
    private let rulesButton = PaLuminousKnob(caption: "Pay Table", flavor: .secondary)
    private var reelTiles: [PaCardFaceTile] = []
    private var spinTimers: [Timer] = []
    private var isSpinning = false

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = PaPaletteVault.obsidianBackdrop
        buildLayout()
        seedInitialReels()
        refreshMeta(summary: "Match suits, ranks, or runs to win.")
    }

    private func buildLayout() {
        backdrop.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backdrop)

        let backButton = UIButton(type: .system)
        backButton.translatesAutoresizingMaskIntoConstraints = false
        backButton.tintColor = .white
        backButton.setImage(UIImage(systemName: "chevron.left", withConfiguration: UIImage.SymbolConfiguration(pointSize: 20, weight: .bold)), for: .normal)
        backButton.addTarget(self, action: #selector(tapBack), for: .touchUpInside)
        view.addSubview(backButton)

        titleLabel.text = "Poker Slot"
        titleLabel.font = PaTypographyLoom.roundedFont(34, weight: .heavy)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabel)

        subtitleLabel.text = "Three reels, all cards, zero betting cash"
        subtitleLabel.font = PaTypographyLoom.bodyFont(14)
        subtitleLabel.textColor = PaPaletteVault.fadedMist
        subtitleLabel.textAlignment = .center
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(subtitleLabel)

        let metaCard = UIView()
        metaCard.translatesAutoresizingMaskIntoConstraints = false
        metaCard.backgroundColor = PaPaletteVault.twilightCurtain.withAlphaComponent(0.85)
        metaCard.layer.cornerRadius = 20
        metaCard.layer.borderWidth = 1
        metaCard.layer.borderColor = PaPaletteVault.cobaltShade.withAlphaComponent(0.25).cgColor
        view.addSubview(metaCard)

        creditsLabel.font = PaTypographyLoom.roundedFont(22, weight: .heavy)
        creditsLabel.textColor = PaPaletteVault.citrineSpark
        creditsLabel.textAlignment = .center
        creditsLabel.translatesAutoresizingMaskIntoConstraints = false
        metaCard.addSubview(creditsLabel)

        bestLabel.font = PaTypographyLoom.bodyFont(14)
        bestLabel.textColor = .white
        bestLabel.textAlignment = .center
        bestLabel.translatesAutoresizingMaskIntoConstraints = false
        metaCard.addSubview(bestLabel)

        resultLabel.font = PaTypographyLoom.roundedFont(16, weight: .bold)
        resultLabel.textColor = PaPaletteVault.tealTidal
        resultLabel.textAlignment = .center
        resultLabel.numberOfLines = 0
        resultLabel.translatesAutoresizingMaskIntoConstraints = false
        metaCard.addSubview(resultLabel)

        reelStack.axis = .horizontal
        reelStack.alignment = .fill
        reelStack.distribution = .fillEqually
        reelStack.spacing = 14
        reelStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(reelStack)

        for _ in 0..<3 {
            let tile = PaCardFaceTile()
            tile.translatesAutoresizingMaskIntoConstraints = false
            tile.heightAnchor.constraint(equalToConstant: 160).isActive = true
            reelStack.addArrangedSubview(tile)
            reelTiles.append(tile)
        }

        spinButton.translatesAutoresizingMaskIntoConstraints = false
        rulesButton.translatesAutoresizingMaskIntoConstraints = false
        spinButton.addTarget(self, action: #selector(tapSpin), for: .touchUpInside)
        rulesButton.addTarget(self, action: #selector(tapRules), for: .touchUpInside)
        view.addSubview(spinButton)
        view.addSubview(rulesButton)

        NSLayoutConstraint.activate([
            backdrop.topAnchor.constraint(equalTo: view.topAnchor),
            backdrop.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            backdrop.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backdrop.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            backButton.widthAnchor.constraint(equalToConstant: 44),
            backButton.heightAnchor.constraint(equalToConstant: 44),

            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 18),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            subtitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            subtitleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            metaCard.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 24),
            metaCard.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            metaCard.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            creditsLabel.topAnchor.constraint(equalTo: metaCard.topAnchor, constant: 18),
            creditsLabel.leadingAnchor.constraint(equalTo: metaCard.leadingAnchor, constant: 16),
            creditsLabel.trailingAnchor.constraint(equalTo: metaCard.trailingAnchor, constant: -16),

            bestLabel.topAnchor.constraint(equalTo: creditsLabel.bottomAnchor, constant: 8),
            bestLabel.leadingAnchor.constraint(equalTo: metaCard.leadingAnchor, constant: 16),
            bestLabel.trailingAnchor.constraint(equalTo: metaCard.trailingAnchor, constant: -16),

            resultLabel.topAnchor.constraint(equalTo: bestLabel.bottomAnchor, constant: 10),
            resultLabel.leadingAnchor.constraint(equalTo: metaCard.leadingAnchor, constant: 16),
            resultLabel.trailingAnchor.constraint(equalTo: metaCard.trailingAnchor, constant: -16),
            resultLabel.bottomAnchor.constraint(equalTo: metaCard.bottomAnchor, constant: -18),

            reelStack.topAnchor.constraint(equalTo: metaCard.bottomAnchor, constant: 28),
            reelStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            reelStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            spinButton.topAnchor.constraint(equalTo: reelStack.bottomAnchor, constant: 28),
            spinButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 36),
            spinButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -36),
            spinButton.heightAnchor.constraint(equalToConstant: 56),

            rulesButton.topAnchor.constraint(equalTo: spinButton.bottomAnchor, constant: 14),
            rulesButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 36),
            rulesButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -36),
            rulesButton.heightAnchor.constraint(equalToConstant: 52)
        ])
    }

    private func seedInitialReels() {
        let seed = [
            PaCardKind(pipCount: 1, emblem: .crimsonHeart),
            PaCardKind(pipCount: 12, emblem: .azureDiamond),
            PaCardKind(pipCount: 13, emblem: .sableSpade)
        ]
        for (index, card) in seed.enumerated() where index < reelTiles.count {
            reelTiles[index].installCard(card)
        }
    }

    private func refreshMeta(summary: String) {
        creditsLabel.text = "Credits: \(engine.credits)"
        bestLabel.text = "Best Credits: \(PaVaultKeeper.shared.slotBestTally)"
        resultLabel.text = summary
    }

    private func spinOnce() {
        guard !isSpinning else { return }
        isSpinning = true
        spinButton.isEnabled = false
        rulesButton.isEnabled = false
        spinTimers.forEach { $0.invalidate() }
        spinTimers.removeAll()

        let outcome = engine.spin()

        for (index, tile) in reelTiles.enumerated() {
            let finalCard = outcome.reels[index]
            let totalTicks = 16 + (index * 5)
            var tick = 0
            let timer = Timer.scheduledTimer(withTimeInterval: 0.045, repeats: true) { [weak self, weak tile] timer in
                guard let self, let tile else {
                    timer.invalidate()
                    return
                }

                tick += 1
                if tick < totalTicks {
                    tile.installCard(self.randomCard())
                    tile.transform = CGAffineTransform(translationX: 0, y: tick.isMultiple(of: 2) ? -6 : 6)
                } else {
                    timer.invalidate()
                    tile.transform = .identity
                    tile.installCard(finalCard)
                    tile.setGlow(outcome.payout > 0)
                    self.finishSpinIfNeeded(outcome: outcome)
                }
            }
            RunLoop.main.add(timer, forMode: .common)
            spinTimers.append(timer)
        }
    }

    private func finishSpinIfNeeded(outcome: PaSlotSpinOutcome) {
        let activeTimers = spinTimers.filter { $0.isValid }
        guard activeTimers.isEmpty else { return }

        PaVaultKeeper.shared.registerSlotTally(outcome.creditsAfterSpin)
        let deltaLine = outcome.payout >= 0 ? "+\(outcome.payout)" : "\(outcome.payout)"
        refreshMeta(summary: "\(outcome.summary) • Spin \(engine.spinCount) • Net \(deltaLine)")
        spinButton.isEnabled = true
        rulesButton.isEnabled = true
        isSpinning = false
        spinTimers.removeAll()
    }

    private func randomCard() -> PaCardKind {
        deck.randomElement() ?? PaCardKind(pipCount: 1, emblem: .sableSpade)
    }

    private func presentPayTable() {
        let body = [
            "Triple same rank + same suit: +120",
            "Straight flush: +80",
            "Three of a kind: +50",
            "Flush: +32",
            "Straight: +24",
            "Pair: +14",
            "Two or more face cards: +8",
            "All red suits: +6",
            "Miss: -10"
        ].joined(separator: "\n")

        let alert = UIAlertController(title: "Pay Table", message: body, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Got it", style: .default))
        present(alert, animated: true)
    }

    @objc private func tapBack() {
        navigationController?.popViewController(animated: true)
    }

    @objc private func tapSpin() {
        spinOnce()
    }

    @objc private func tapRules() {
        presentPayTable()
    }
}
