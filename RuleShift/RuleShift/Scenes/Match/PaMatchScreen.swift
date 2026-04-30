//
//  PaMatchScreen.swift
//  RuleShift
//

import UIKit

final class PaMatchScreen: UIViewController {

    private let mode: PaMatchMode
    private let engine: PaMatchEngine
    private let backdrop: PaGradientBackdrop

    private let topBarView: UIView
    private let scoreLabel: UILabel
    private let livesStack: UIStackView
    private let roundLabel: UILabel

    private let edictRegion: UIView
    private let edictTitleLabel: UILabel
    private let edictChipStack: UIStackView
    private let edictCountdownLabel: UILabel
    private var edictHideTimer: Timer?
    private var edictCountdown: Int = 3
    private var renderedEdictIDs: [UUID] = []
    private var hasIgnited = false

    private let tableRegion: UIView
    private let anchorCardTile: PaCardFaceTile
    private let comboLabel: UILabel
    private let comboGainLabel: UILabel

    private let handRegion: UIView
    private var handTiles: [PaCardFaceTile] = []

    private let lockKnob: PaLuminousKnob

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    init(mode: PaMatchMode) {
        self.mode = mode
        self.engine = PaMatchEngine(mode: mode)
        self.backdrop = PaGradientBackdrop()

        self.topBarView = UIView()
        self.scoreLabel = UILabel()
        self.livesStack = UIStackView()
        self.roundLabel = UILabel()

        self.edictRegion = UIView()
        self.edictTitleLabel = UILabel()
        self.edictChipStack = UIStackView()
        self.edictCountdownLabel = UILabel()

        self.tableRegion = UIView()
        self.anchorCardTile = PaCardFaceTile()
        self.comboLabel = UILabel()
        self.comboGainLabel = UILabel()

        self.handRegion = UIView()
        self.lockKnob = PaLuminousKnob(caption: "Lock Round", flavor: .secondary)
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = PaPaletteVault.obsidianBackdrop
        buildLayout()
        applyModeStyling()
        engine.listener = self
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard !hasIgnited else { return }
        hasIgnited = true
        DispatchQueue.main.async { [weak self] in
            self?.engine.ignite()
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        edictHideTimer?.invalidate()
    }

    // MARK: - Layout

    private func buildLayout() {
        backdrop.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backdrop)
        NSLayoutConstraint.activate([
            backdrop.topAnchor.constraint(equalTo: view.topAnchor),
            backdrop.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            backdrop.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backdrop.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        buildTopBar()
        buildEdictRegion()
        buildTableRegion()
        buildHandRegion()
        buildBottomKnobs()
    }

    private func buildTopBar() {
        topBarView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(topBarView)
        NSLayoutConstraint.activate([
            topBarView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            topBarView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            topBarView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            topBarView.heightAnchor.constraint(equalToConstant: 52)
        ])

        let backBtn = UIButton(type: .system)
        let conf = UIImage.SymbolConfiguration(pointSize: 20, weight: .bold)
        backBtn.setImage(UIImage(systemName: "chevron.left", withConfiguration: conf), for: .normal)
        backBtn.tintColor = .white
        backBtn.translatesAutoresizingMaskIntoConstraints = false
        backBtn.addTarget(self, action: #selector(tapBack), for: .touchUpInside)
        topBarView.addSubview(backBtn)

        scoreLabel.font = PaTypographyLoom.roundedFont(22, weight: .heavy)
        scoreLabel.textColor = PaPaletteVault.citrineSpark
        scoreLabel.textAlignment = .center
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        topBarView.addSubview(scoreLabel)

        livesStack.axis = .horizontal
        livesStack.alignment = .center
        livesStack.spacing = 5
        livesStack.translatesAutoresizingMaskIntoConstraints = false
        topBarView.addSubview(livesStack)
        for _ in 0..<3 {
            let heart = UIImageView()
            heart.preferredSymbolConfiguration = UIImage.SymbolConfiguration(pointSize: 18, weight: .bold)
            heart.contentMode = .scaleAspectFit
            heart.tintColor = PaPaletteVault.emberGlow
            heart.translatesAutoresizingMaskIntoConstraints = false
            heart.widthAnchor.constraint(equalToConstant: 20).isActive = true
            heart.heightAnchor.constraint(equalToConstant: 20).isActive = true
            livesStack.addArrangedSubview(heart)
        }

        roundLabel.font = PaTypographyLoom.roundedFont(12, weight: .medium)
        roundLabel.textColor = PaPaletteVault.fadedMist
        roundLabel.textAlignment = .center
        roundLabel.translatesAutoresizingMaskIntoConstraints = false
        topBarView.addSubview(roundLabel)

        NSLayoutConstraint.activate([
            backBtn.leadingAnchor.constraint(equalTo: topBarView.leadingAnchor),
            backBtn.centerYAnchor.constraint(equalTo: topBarView.centerYAnchor),
            backBtn.widthAnchor.constraint(equalToConstant: 44),
            backBtn.heightAnchor.constraint(equalToConstant: 44),

            scoreLabel.centerXAnchor.constraint(equalTo: topBarView.centerXAnchor),
            scoreLabel.topAnchor.constraint(equalTo: topBarView.topAnchor, constant: 6),

            roundLabel.centerXAnchor.constraint(equalTo: topBarView.centerXAnchor),
            roundLabel.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 2),

            livesStack.trailingAnchor.constraint(equalTo: topBarView.trailingAnchor),
            livesStack.centerYAnchor.constraint(equalTo: topBarView.centerYAnchor)
        ])
    }

    private func buildEdictRegion() {
        edictRegion.translatesAutoresizingMaskIntoConstraints = false
        edictRegion.backgroundColor = PaPaletteVault.twilightCurtain.withAlphaComponent(0.85)
        edictRegion.layer.cornerRadius = 20
        view.addSubview(edictRegion)

        NSLayoutConstraint.activate([
            edictRegion.topAnchor.constraint(equalTo: topBarView.bottomAnchor, constant: 10),
            edictRegion.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            edictRegion.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])

        edictTitleLabel.text = "ACTIVE LAWS"
        edictTitleLabel.font = PaTypographyLoom.roundedFont(11, weight: .heavy)
        edictTitleLabel.textColor = PaPaletteVault.fadedMist
        edictTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        edictRegion.addSubview(edictTitleLabel)

        edictChipStack.axis = .horizontal
        edictChipStack.spacing = 8
        edictChipStack.distribution = .fillEqually
        edictChipStack.translatesAutoresizingMaskIntoConstraints = false
        edictRegion.addSubview(edictChipStack)

        edictCountdownLabel.font = PaTypographyLoom.roundedFont(13, weight: .bold)
        edictCountdownLabel.textColor = PaPaletteVault.citrineSpark
        edictCountdownLabel.textAlignment = .center
        edictCountdownLabel.translatesAutoresizingMaskIntoConstraints = false
        edictRegion.addSubview(edictCountdownLabel)

        NSLayoutConstraint.activate([
            edictTitleLabel.topAnchor.constraint(equalTo: edictRegion.topAnchor, constant: 10),
            edictTitleLabel.leadingAnchor.constraint(equalTo: edictRegion.leadingAnchor, constant: 14),

            edictCountdownLabel.centerYAnchor.constraint(equalTo: edictTitleLabel.centerYAnchor),
            edictCountdownLabel.trailingAnchor.constraint(equalTo: edictRegion.trailingAnchor, constant: -14),

            edictChipStack.topAnchor.constraint(equalTo: edictTitleLabel.bottomAnchor, constant: 8),
            edictChipStack.leadingAnchor.constraint(equalTo: edictRegion.leadingAnchor, constant: 12),
            edictChipStack.trailingAnchor.constraint(equalTo: edictRegion.trailingAnchor, constant: -12),
            edictChipStack.bottomAnchor.constraint(equalTo: edictRegion.bottomAnchor, constant: -12),
            edictChipStack.heightAnchor.constraint(equalToConstant: 60)
        ])
    }

    private func buildTableRegion() {
        tableRegion.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableRegion)

        NSLayoutConstraint.activate([
            tableRegion.topAnchor.constraint(equalTo: edictRegion.bottomAnchor, constant: 16),
            tableRegion.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            tableRegion.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            tableRegion.heightAnchor.constraint(equalToConstant: PaMetricCodex.scale(160))
        ])

        anchorCardTile.translatesAutoresizingMaskIntoConstraints = false
        tableRegion.addSubview(anchorCardTile)

        let cardW = PaMetricCodex.scale(90)
        let cardH = PaMetricCodex.scale(126)
        NSLayoutConstraint.activate([
            anchorCardTile.centerXAnchor.constraint(equalTo: tableRegion.centerXAnchor),
            anchorCardTile.centerYAnchor.constraint(equalTo: tableRegion.centerYAnchor),
            anchorCardTile.widthAnchor.constraint(equalToConstant: cardW),
            anchorCardTile.heightAnchor.constraint(equalToConstant: cardH)
        ])

        comboLabel.font = PaTypographyLoom.roundedFont(PaMetricCodex.scale(42), weight: .heavy)
        comboLabel.textColor = PaPaletteVault.violetHush
        comboLabel.textAlignment = .center
        comboLabel.translatesAutoresizingMaskIntoConstraints = false
        tableRegion.addSubview(comboLabel)

        comboGainLabel.font = PaTypographyLoom.roundedFont(18, weight: .bold)
        comboGainLabel.textColor = PaPaletteVault.jadeWhisper
        comboGainLabel.textAlignment = .center
        comboGainLabel.alpha = 0
        comboGainLabel.translatesAutoresizingMaskIntoConstraints = false
        tableRegion.addSubview(comboGainLabel)

        NSLayoutConstraint.activate([
            comboLabel.trailingAnchor.constraint(equalTo: anchorCardTile.leadingAnchor, constant: -16),
            comboLabel.centerYAnchor.constraint(equalTo: tableRegion.centerYAnchor),

            comboGainLabel.leadingAnchor.constraint(equalTo: anchorCardTile.trailingAnchor, constant: 12),
            comboGainLabel.centerYAnchor.constraint(equalTo: tableRegion.centerYAnchor)
        ])
    }

    private func buildHandRegion() {
        handRegion.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(handRegion)

        NSLayoutConstraint.activate([
            handRegion.topAnchor.constraint(equalTo: tableRegion.bottomAnchor, constant: 12),
            handRegion.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
            handRegion.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -8),
            handRegion.heightAnchor.constraint(equalToConstant: PaMetricCodex.scale(140))
        ])

        let cardW = PaMetricCodex.scale(82)
        let cardH = PaMetricCodex.scale(115)
        let gap: CGFloat = 8
        let handStack = UIStackView()
        handStack.axis = .horizontal
        handStack.spacing = gap
        handStack.distribution = .fillEqually
        handStack.translatesAutoresizingMaskIntoConstraints = false
        handRegion.addSubview(handStack)
        NSLayoutConstraint.activate([
            handStack.leadingAnchor.constraint(equalTo: handRegion.leadingAnchor, constant: 4),
            handStack.trailingAnchor.constraint(equalTo: handRegion.trailingAnchor, constant: -4),
            handStack.centerYAnchor.constraint(equalTo: handRegion.centerYAnchor),
            handStack.heightAnchor.constraint(equalToConstant: cardH),
            handStack.widthAnchor.constraint(lessThanOrEqualToConstant: cardW * 6 + gap * 5)
        ])

        for _ in 0..<6 {
            let tile = PaCardFaceTile()
            tile.translatesAutoresizingMaskIntoConstraints = false
            handStack.addArrangedSubview(tile)
            handTiles.append(tile)
        }
    }

    private func buildBottomKnobs() {
        lockKnob.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(lockKnob)
        NSLayoutConstraint.activate([
            lockKnob.topAnchor.constraint(equalTo: handRegion.bottomAnchor, constant: 14),
            lockKnob.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            lockKnob.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            lockKnob.heightAnchor.constraint(equalToConstant: 52),
            lockKnob.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -12)
        ])
        lockKnob.addTarget(self, action: #selector(tapLock), for: .touchUpInside)
    }

    private func applyModeStyling() {
        scoreLabel.textColor = mode.accentColor
        edictCountdownLabel.textColor = mode.accentColor
        comboLabel.textColor = mode.accentColor
        edictRegion.layer.borderWidth = 1
        edictRegion.layer.borderColor = mode.accentColor.withAlphaComponent(0.35).cgColor
        tableRegion.layer.cornerRadius = 24
        tableRegion.layer.borderWidth = 1
        tableRegion.layer.borderColor = mode.accentColor.withAlphaComponent(0.2).cgColor
        switch mode {
        case .classic:
            lockKnob.updateCaption("Lock Round")
        case .sprint:
            lockKnob.updateCaption("Bank Fast")
        case .endless:
            lockKnob.updateCaption("Hold Line")
        }
    }

    // MARK: - Refresh UI

    private func refreshAll() {
        refreshScore()
        refreshLives()
        refreshEdicts()
        applyEdictVisibilityState(animated: false)
        refreshAnchor()
        refreshHand()
        refreshCombo()
    }

    private func refreshScore() {
        if let scoreTarget = engine.scoreTarget {
            scoreLabel.text = "\(engine.tallyScore) / \(scoreTarget)"
        } else {
            scoreLabel.text = "\(engine.tallyScore)"
        }
        roundLabel.text = "\(mode.titleText) • Round \(engine.roundIndex)"
    }

    private func refreshLives() {
        for (i, view) in livesStack.arrangedSubviews.enumerated() {
            guard let heart = view as? UIImageView else { continue }
            let isAlive = i < engine.livesLeft
            heart.image = UIImage(systemName: isAlive ? "heart.fill" : "heart")
            heart.tintColor = isAlive ? PaPaletteVault.emberGlow : PaPaletteVault.fadedMist
        }
    }

    private func refreshEdicts() {
        let currentIDs = engine.activeEdicts.map(\.quillStamp)
        guard currentIDs != renderedEdictIDs else { return }
        renderedEdictIDs = currentIDs

        edictChipStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        for edict in engine.activeEdicts {
            let chip = PaEdictChip(edict: edict)
            edictChipStack.addArrangedSubview(chip)
        }
        if engine.activeEdicts.isEmpty {
            let placeholder = UILabel()
            placeholder.text = "No laws yet"
            placeholder.font = PaTypographyLoom.bodyFont(13)
            placeholder.textColor = PaPaletteVault.fadedMist
            placeholder.textAlignment = .center
            edictChipStack.addArrangedSubview(placeholder)
        }
    }

    private func refreshAnchor() {
        if let card = engine.anchorCard {
            anchorCardTile.installCard(card)
        }
    }

    private func refreshHand() {
        let cards = engine.handReserve
        for (i, tile) in handTiles.enumerated() {
            if i < cards.count {
                tile.isHidden = false
                tile.installCard(cards[i]) { [weak self] card in
                    self?.attemptPlayCard(card)
                }
            } else {
                tile.isHidden = true
            }
        }
    }

    private func refreshCombo() {
        comboLabel.text = engine.comboCount > 0 ? "x\(engine.comboCount)" : ""
    }

    // MARK: - Actions

    @objc private func tapBack() {
        let dlg = PaOrnateDialog(
            title: "Quit Match?",
            body: "Your current progress will be lost.",
            perches: [
                .init(caption: "Quit", flavor: .danger, handler: { [weak self] in
                    self?.navigationController?.popViewController(animated: true)
                }),
                .init(caption: "Keep Playing", flavor: .subtle, handler: {})
            ]
        )
        present(dlg, animated: true)
    }

    @objc private func tapLock() {
        engine.stopAndLockRound()
    }

    private func attemptPlayCard(_ card: PaCardKind) {
        guard engine.outcome == .pending else { return }
        engine.attemptPlay(card)
    }

    // MARK: - Edict Briefing

    private func showEdictBriefing() {
        edictCountdown = engine.previewSeconds
        edictCountdownLabel.text = "Hiding in \(edictCountdown)s"
        applyEdictVisibilityState(animated: false)
        edictHideTimer?.invalidate()
        edictHideTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] t in
            guard let self = self else { t.invalidate(); return }
            self.edictCountdown -= 1
            if self.edictCountdown > 0 {
                self.edictCountdownLabel.text = "Hiding in \(self.edictCountdown)s"
            } else {
                t.invalidate()
                self.engine.dismissEdictBriefing()
                self.edictCountdownLabel.text = "Hidden"
                self.applyEdictVisibilityState(animated: true)
            }
        }
    }

    private func applyEdictVisibilityState(animated: Bool) {
        let visible = engine.brieflyVisibleEdicts
        let updates = {
            self.edictRegion.alpha = 1
            self.edictChipStack.alpha = visible ? 1 : 0
        }
        if animated {
            UIView.animate(withDuration: 0.25, animations: updates)
        } else {
            updates()
        }
    }

    // MARK: - Animations

    private func animateComboGain(_ gained: Int) {
        comboGainLabel.text = "+\(gained)"
        comboGainLabel.alpha = 1
        comboGainLabel.transform = .identity
        UIView.animate(withDuration: 0.6, delay: 0, options: [.curveEaseOut]) {
            self.comboGainLabel.transform = CGAffineTransform(translationX: 0, y: -30)
            self.comboGainLabel.alpha = 0
        }
        UIView.animate(withDuration: 0.15, animations: {
            self.comboLabel.transform = CGAffineTransform(scaleX: 1.4, y: 1.4)
        }) { _ in
            UIView.animate(withDuration: 0.15) { self.comboLabel.transform = .identity }
        }
    }

    private func animateBreach() {
        let flash = UIView(frame: view.bounds)
        flash.backgroundColor = PaPaletteVault.emberGlow.withAlphaComponent(0.35)
        flash.isUserInteractionEnabled = false
        view.addSubview(flash)
        UIView.animate(withDuration: 0.4, animations: {
            flash.alpha = 0
        }) { _ in flash.removeFromSuperview() }

        let anim = CAKeyframeAnimation(keyPath: "transform.translation.x")
        anim.timingFunction = CAMediaTimingFunction(name: .linear)
        anim.duration = 0.4
        anim.values = [-8, 8, -6, 6, -4, 4, 0]
        anchorCardTile.layer.add(anim, forKey: "shake")
    }

    private func showConclusionScreen(outcome: PaRoundOutcome, score: Int) {
        let result = PaResultScreen(
            mode: mode,
            outcome: outcome,
            finalTally: score,
            finalRound: engine.roundIndex,
            onAgain: { [weak self] in
                self?.edictChipStack.alpha = 1
                self?.edictRegion.alpha = 1
                self?.comboLabel.text = ""
                self?.renderedEdictIDs = []
                self?.engine.ignite()
            },
            onHome: { [weak self] in
                self?.navigationController?.popViewController(animated: true)
            }
        )
        present(result, animated: true)
    }
}

// MARK: - PaEngineListener

extension PaMatchScreen: PaEngineListener {

    func engineDidMutate(_ engine: PaMatchEngine) {
        performOnMain { [weak self] in
            self?.refreshAll()
        }
    }

    func engineAnnouncedBreach(_ engine: PaMatchEngine, breach: String) {
        performOnMain { [weak self] in
            self?.animateBreach()
            if PaVaultKeeper.shared.hapticFlag {
                UINotificationFeedbackGenerator().notificationOccurred(.error)
            }
        }
    }

    func engineAnnouncedCombo(_ engine: PaMatchEngine, count: Int, gained: Int) {
        performOnMain { [weak self] in
            self?.refreshCombo()
            self?.animateComboGain(gained)
            if PaVaultKeeper.shared.hapticFlag {
                UIImpactFeedbackGenerator(style: .light).impactOccurred()
            }
        }
    }

    func engineDidConclude(_ engine: PaMatchEngine, outcome: PaRoundOutcome, finalScore: Int) {
        PaVaultKeeper.shared.registerTally(finalScore, for: mode)
        if mode == .endless {
            PaVaultKeeper.shared.registerEndlessRound(engine.roundIndex)
        }
        performOnMain { [weak self] in
            self?.showConclusionScreen(outcome: outcome, score: finalScore)
        }
    }

    func engineDidPresentEdicts(_ engine: PaMatchEngine) {
        performOnMain { [weak self] in
            self?.refreshAll()
            self?.showEdictBriefing()
        }
    }

    private func performOnMain(_ work: @escaping () -> Void) {
        if Thread.isMainThread {
            work()
        } else {
            DispatchQueue.main.async {
                work()
            }
        }
    }
}
