//
//  PaResultScreen.swift
//  RuleShift
//

import UIKit

final class PaResultScreen: UIViewController {

    private let mode: PaMatchMode
    private let outcome: PaRoundOutcome
    private let finalTally: Int
    private let finalRound: Int
    private let onAgain: () -> Void
    private let onHome: () -> Void

    init(mode: PaMatchMode, outcome: PaRoundOutcome, finalTally: Int, finalRound: Int,
         onAgain: @escaping () -> Void, onHome: @escaping () -> Void) {
        self.mode = mode
        self.outcome = outcome
        self.finalTally = finalTally
        self.finalRound = finalRound
        self.onAgain = onAgain
        self.onHome = onHome
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
    }
    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.black.withAlphaComponent(0.7)

        let panel = UIView()
        panel.translatesAutoresizingMaskIntoConstraints = false
        panel.layer.cornerRadius = 28
        panel.layer.masksToBounds = false
        panel.layer.shadowColor = UIColor.black.cgColor
        panel.layer.shadowOpacity = 0.5
        panel.layer.shadowRadius = 20
        view.addSubview(panel)

        let grad = CAGradientLayer()
        grad.colors = outcome == .victory ? PaPaletteVault.goldGradient()
            : [PaPaletteVault.twilightCurtain.cgColor, PaPaletteVault.obsidianBackdrop.cgColor]
        grad.startPoint = CGPoint(x: 0, y: 0)
        grad.endPoint = CGPoint(x: 1, y: 1)
        grad.cornerRadius = 28
        panel.layer.insertSublayer(grad, at: 0)

        let headline = UILabel()
        headline.text = outcome == .victory ? "Triumph!" : "Collapsed"
        headline.font = PaTypographyLoom.roundedFont(36, weight: .heavy)
        headline.textColor = .white
        headline.textAlignment = .center
        headline.translatesAutoresizingMaskIntoConstraints = false

        let tally = UILabel()
        tally.text = outcomeLine()
        tally.font = PaTypographyLoom.roundedFont(22, weight: .bold)
        tally.textColor = .white
        tally.textAlignment = .center
        tally.translatesAutoresizingMaskIntoConstraints = false

        let best = UILabel()
        best.text = bestLine()
        best.font = PaTypographyLoom.bodyFont(16)
        best.textColor = PaPaletteVault.fadedMist
        best.textAlignment = .center
        best.translatesAutoresizingMaskIntoConstraints = false

        let again = PaLuminousKnob(caption: "Play Again", flavor: .primary) { [weak self] in
            self?.dismiss(animated: true) { self?.onAgain() }
        }
        let home = PaLuminousKnob(caption: "Back to Portal", flavor: .subtle) { [weak self] in
            self?.dismiss(animated: true) { self?.onHome() }
        }
        again.heightAnchor.constraint(equalToConstant: 52).isActive = true
        home.heightAnchor.constraint(equalToConstant: 52).isActive = true

        let stack = UIStackView(arrangedSubviews: [headline, tally, best, again, home])
        stack.axis = .vertical
        stack.spacing = 12
        stack.setCustomSpacing(24, after: best)
        stack.translatesAutoresizingMaskIntoConstraints = false
        panel.addSubview(stack)

        NSLayoutConstraint.activate([
            panel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            panel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            panel.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 24),
            panel.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -24),
            panel.widthAnchor.constraint(lessThanOrEqualToConstant: 420),
            panel.widthAnchor.constraint(greaterThanOrEqualToConstant: 280),

            stack.topAnchor.constraint(equalTo: panel.topAnchor, constant: 28),
            stack.bottomAnchor.constraint(equalTo: panel.bottomAnchor, constant: -24),
            stack.leadingAnchor.constraint(equalTo: panel.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: panel.trailingAnchor, constant: -20)
        ])
        DispatchQueue.main.async {
            grad.frame = panel.bounds
        }
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        for sub in view.subviews {
            if let layer = sub.layer.sublayers?.first as? CAGradientLayer {
                layer.frame = sub.bounds
            }
        }
    }

    private func outcomeLine() -> String {
        if mode == .endless {
            return "Score: \(finalTally) • Round: \(finalRound)"
        }
        return "Score: \(finalTally)"
    }

    private func bestLine() -> String {
        if mode == .endless {
            return "Best Score: \(PaVaultKeeper.shared.topTally(for: mode)) • Best Round: \(PaVaultKeeper.shared.endlessBestRound)"
        }
        return "\(mode.titleText) Best: \(PaVaultKeeper.shared.topTally(for: mode))"
    }
}
