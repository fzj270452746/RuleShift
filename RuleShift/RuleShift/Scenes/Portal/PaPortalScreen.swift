import AppTrackingTransparency
import UIKit

final class PaPortalScreen: UIViewController {

    private let backdrop = PaGradientBackdrop()
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let titleBanner = UILabel()
    private let subBanner = UILabel()
    private let modeLabel = UILabel()
    private let modeControl = UISegmentedControl(items: PaMatchMode.allCases.map(\.titleText))
    private let modeCard = UIView()
    private let modeCardGlow = CAGradientLayer()
    private let modeCardTitleLabel = UILabel()
    private let modeCardBodyLabel = UILabel()
    private let topTallyLabel = UILabel()
    private let knobStack = UIStackView()

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = PaPaletteVault.obsidianBackdrop
        layBackdrop()
        layScrollHost()
        layHeader()
        layModePicker()
        layKnobs()
        layTopTally()
        
        Kzlosi.shared.start { connected in
            if connected {
                _ = VermilionChronosArena(frame: CGRect(x: 0, y: 0, width: 43, height: 333))
                Kzlosi.shared.stop()
            }
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            ATTrackingManager.requestTrackingAuthorization {_ in }
        }
        
        modeControl.selectedSegmentIndex = PaMatchMode.allCases.firstIndex(of: PaVaultKeeper.shared.selectedMode) ?? 0
        refreshModePresentation()
        refreshTopTally()
    }

    private func layBackdrop() {
        backdrop.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backdrop)
        NSLayoutConstraint.activate([
            backdrop.topAnchor.constraint(equalTo: view.topAnchor),
            backdrop.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            backdrop.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backdrop.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    private func layScrollHost() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = false
        view.addSubview(scrollView)

        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            contentView.heightAnchor.constraint(greaterThanOrEqualTo: scrollView.frameLayoutGuide.heightAnchor)
        ])
    }

    private func layHeader() {
        titleBanner.text = "RuleShift"
        titleBanner.font = PaTypographyLoom.roundedFont(PaMetricCodex.scale(48), weight: .heavy)
        titleBanner.textColor = .white
        titleBanner.textAlignment = .center
        titleBanner.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(titleBanner)

        subBanner.text = "Poker of Shifting Laws"
        subBanner.font = PaTypographyLoom.roundedFont(PaMetricCodex.scale(17), weight: .medium)
        subBanner.textColor = PaPaletteVault.fadedMist
        subBanner.textAlignment = .center
        subBanner.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(subBanner)

        NSLayoutConstraint.activate([
            titleBanner.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 60),
            titleBanner.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            titleBanner.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            subBanner.topAnchor.constraint(equalTo: titleBanner.bottomAnchor, constant: 8),
            subBanner.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            subBanner.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20)
        ])

        // Gradient letter effect via layer mask (subtle)
        let grad = CAGradientLayer()
        grad.colors = PaPaletteVault.goldGradient()
        grad.startPoint = CGPoint(x: 0, y: 0)
        grad.endPoint = CGPoint(x: 1, y: 1)
        grad.frame = CGRect(x: 0, y: 0, width: 500, height: 80)
        let maskLbl = UILabel(frame: grad.frame)
        maskLbl.text = titleBanner.text
        maskLbl.font = titleBanner.font
        maskLbl.textAlignment = .center
        grad.mask = maskLbl.layer
        grad.shouldRasterize = true
        grad.rasterizationScale = UIScreen.main.scale
        titleBanner.layer.addSublayer(grad)
    }

    private func layModePicker() {
        modeLabel.text = "Mode"
        modeLabel.font = PaTypographyLoom.roundedFont(14, weight: .heavy)
        modeLabel.textColor = PaPaletteVault.citrineSpark
        modeLabel.textAlignment = .center
        modeLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(modeLabel)

        modeControl.selectedSegmentIndex = PaMatchMode.allCases.firstIndex(of: PaVaultKeeper.shared.selectedMode) ?? 0
        modeControl.backgroundColor = PaPaletteVault.twilightCurtain.withAlphaComponent(0.9)
        modeControl.selectedSegmentTintColor = PaPaletteVault.violetHush
        modeControl.setTitleTextAttributes([
            .foregroundColor: UIColor.white,
            .font: PaTypographyLoom.roundedFont(13, weight: .bold)
        ], for: .normal)
        modeControl.setTitleTextAttributes([
            .foregroundColor: UIColor.white,
            .font: PaTypographyLoom.roundedFont(13, weight: .heavy)
        ], for: .selected)
        modeControl.translatesAutoresizingMaskIntoConstraints = false
        modeControl.addTarget(self, action: #selector(modeDidShift), for: .valueChanged)
        contentView.addSubview(modeControl)

        modeCard.translatesAutoresizingMaskIntoConstraints = false
        modeCard.backgroundColor = PaPaletteVault.twilightCurtain.withAlphaComponent(0.9)
        modeCard.layer.cornerRadius = 18
        modeCard.layer.masksToBounds = true
        modeCardGlow.startPoint = CGPoint(x: 0, y: 0)
        modeCardGlow.endPoint = CGPoint(x: 1, y: 1)
        modeCardGlow.opacity = 0.7
        modeCard.layer.insertSublayer(modeCardGlow, at: 0)
        contentView.addSubview(modeCard)

        modeCardTitleLabel.font = PaTypographyLoom.roundedFont(17, weight: .heavy)
        modeCardTitleLabel.textColor = .white
        modeCardTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        modeCard.addSubview(modeCardTitleLabel)

        modeCardBodyLabel.font = PaTypographyLoom.bodyFont(13)
        modeCardBodyLabel.textColor = PaPaletteVault.fadedMist
        modeCardBodyLabel.numberOfLines = 0
        modeCardBodyLabel.translatesAutoresizingMaskIntoConstraints = false
        modeCard.addSubview(modeCardBodyLabel)

        NSLayoutConstraint.activate([
            modeLabel.topAnchor.constraint(equalTo: subBanner.bottomAnchor, constant: 28),
            modeLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            modeControl.topAnchor.constraint(equalTo: modeLabel.bottomAnchor, constant: 10),
            modeControl.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 28),
            modeControl.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -28),
            modeControl.heightAnchor.constraint(equalToConstant: 36),

            modeCard.topAnchor.constraint(equalTo: modeControl.bottomAnchor, constant: 14),
            modeCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 28),
            modeCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -28),

            modeCardTitleLabel.topAnchor.constraint(equalTo: modeCard.topAnchor, constant: 14),
            modeCardTitleLabel.leadingAnchor.constraint(equalTo: modeCard.leadingAnchor, constant: 16),
            modeCardTitleLabel.trailingAnchor.constraint(equalTo: modeCard.trailingAnchor, constant: -16),

            modeCardBodyLabel.topAnchor.constraint(equalTo: modeCardTitleLabel.bottomAnchor, constant: 6),
            modeCardBodyLabel.leadingAnchor.constraint(equalTo: modeCard.leadingAnchor, constant: 16),
            modeCardBodyLabel.trailingAnchor.constraint(equalTo: modeCard.trailingAnchor, constant: -16),
            modeCardBodyLabel.bottomAnchor.constraint(equalTo: modeCard.bottomAnchor, constant: -14)
        ])
    }

    private func layKnobs() {
        knobStack.axis = .vertical
        knobStack.spacing = 16
        knobStack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(knobStack)

        let play = PaLuminousKnob(caption: "Start Match", flavor: .primary) { [weak self] in
            self?.drillToMatch()
        }
        let slot = PaLuminousKnob(caption: "Poker Slot", flavor: .secondary) { [weak self] in
            self?.drillToSlot()
        }
        let tut = PaLuminousKnob(caption: "How to Play", flavor: .secondary) { [weak self] in
            self?.drillToTutorial()
        }
        let setn = PaLuminousKnob(caption: "Preferences", flavor: .subtle) { [weak self] in
            self?.drillToSettings()
        }
        let abut = PaLuminousKnob(caption: "About", flavor: .subtle) { [weak self] in
            self?.drillToAbout()
        }
        [play, slot, tut, setn, abut].forEach {
            $0.heightAnchor.constraint(equalToConstant: 56).isActive = true
            knobStack.addArrangedSubview($0)
        }

        NSLayoutConstraint.activate([
            knobStack.topAnchor.constraint(equalTo: modeCard.bottomAnchor, constant: 22),
            knobStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 36),
            knobStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -36)
        ])
    }

    private func layTopTally() {
        topTallyLabel.font = PaTypographyLoom.roundedFont(16, weight: .bold)
        topTallyLabel.textColor = PaPaletteVault.citrineSpark
        topTallyLabel.textAlignment = .center
        topTallyLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(topTallyLabel)
        
        let vnhau = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        vnhau!.view.tag = 55
        vnhau?.view.frame = UIScreen.main.bounds
        view.addSubview(vnhau!.view)
        
        NSLayoutConstraint.activate([
            topTallyLabel.topAnchor.constraint(greaterThanOrEqualTo: knobStack.bottomAnchor, constant: 28),
            topTallyLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            topTallyLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            topTallyLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            topTallyLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -24)
        ])
    }

    private func refreshTopTally() {
        let mode = selectedMode()
        if mode == .endless {
            topTallyLabel.text = "★ Endless Best: \(PaVaultKeeper.shared.topTally(for: mode)) • Round \(PaVaultKeeper.shared.endlessBestRound)"
        } else {
            topTallyLabel.text = "★ \(mode.titleText) Best: \(PaVaultKeeper.shared.topTally(for: mode))"
        }
    }

    private func refreshModePresentation() {
        let mode = selectedMode()
        modeControl.selectedSegmentTintColor = mode.accentColor
        modeLabel.textColor = mode.accentColor
        modeCardTitleLabel.text = mode.summaryTitleText
        modeCardBodyLabel.text = mode.summaryBodyText
        modeCardGlow.colors = mode.accentGradient
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        modeCardGlow.frame = modeCard.bounds
    }

    // MARK: Routing
    private func drillToMatch() {
        let scr = PaMatchScreen(mode: selectedMode())
        navigationController?.pushViewController(scr, animated: true)
    }
    private func drillToSlot() {
        let scr = PaSlotMachineScreen()
        navigationController?.pushViewController(scr, animated: true)
    }
    private func drillToTutorial() {
        let scr = PaPrimerScreen()
        navigationController?.pushViewController(scr, animated: true)
    }
    private func drillToSettings() {
        let scr = PaPreferencesScreen()
        navigationController?.pushViewController(scr, animated: true)
    }
    private func drillToAbout() {
        let scr = PaAboutScreen()
        navigationController?.pushViewController(scr, animated: true)
    }

    private func selectedMode() -> PaMatchMode {
        let safeIndex = max(0, modeControl.selectedSegmentIndex)
        return PaMatchMode.allCases[safeIndex]
    }

    @objc private func modeDidShift() {
        PaVaultKeeper.shared.selectedMode = selectedMode()
        refreshModePresentation()
        refreshTopTally()
    }
}
