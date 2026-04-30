//
//  PaPrimerScreen.swift
//  RuleShift
//

import UIKit

final class PaPrimerScreen: UIViewController {

    private let backdrop = PaGradientBackdrop()
    private let scroll = UIScrollView()
    private let content = UIStackView()

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = PaPaletteVault.obsidianBackdrop
        backdrop.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backdrop)
        NSLayoutConstraint.activate([
            backdrop.topAnchor.constraint(equalTo: view.topAnchor),
            backdrop.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            backdrop.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backdrop.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        let bar = PaTopBar(title: "How To Play", onBack: { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        })
        bar.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bar)
        NSLayoutConstraint.activate([
            bar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            bar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bar.heightAnchor.constraint(equalToConstant: 56)
        ])

        scroll.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll)
        NSLayoutConstraint.activate([
            scroll.topAnchor.constraint(equalTo: bar.bottomAnchor),
            scroll.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scroll.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scroll.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])

        content.axis = .vertical
        content.spacing = 14
        content.translatesAutoresizingMaskIntoConstraints = false
        scroll.addSubview(content)
        NSLayoutConstraint.activate([
            content.topAnchor.constraint(equalTo: scroll.topAnchor, constant: 16),
            content.bottomAnchor.constraint(equalTo: scroll.bottomAnchor, constant: -24),
            content.leadingAnchor.constraint(equalTo: scroll.leadingAnchor, constant: 24),
            content.trailingAnchor.constraint(equalTo: scroll.trailingAnchor, constant: -24),
            content.widthAnchor.constraint(equalTo: scroll.widthAnchor, constant: -48)
        ])

        let entries: [(String, String)] = [
            ("RuleShift", "A solo card puzzle where the rules of legal play keep changing every round. Read the laws fast, then build safe chains before they break you."),
            ("Classic", "The standard match. Reach 100 points with 6 cards, 3 lives and a 3-second law preview."),
            ("Sprint", "A short run. Start with 5 cards, 2 lives and only 2 seconds to read the laws. Target score is 45."),
            ("Endless", "No score cap. Survive as many rounds as possible while chasing the best score and deepest round."),
            ("Core Loop", "Draw a hand, study the flashed laws, then play cards that satisfy every active rule. Lock your round when the combo feels valuable."),
            ("Shifting Laws", "Up to 3 laws stay active at once. Each new round adds one fresh law, while older laws expire over time."),
            ("Combo Scoring", "Every legal play raises combo count. The more laws active, the more each step in the chain is worth."),
            ("Lock Or Risk", "Tap Lock to bank your progress safely. Keep playing only if you think you can satisfy all current laws."),
            ("Breach", "Break any active law and the chain ends immediately. You lose the round flow, your combo resets, and pressure rises."),
            ("Poker Slot", "A separate arcade mode using 3 card reels. Spin to line up poker-like patterns such as pairs, flushes, straights and triples."),
            ("Slot Payouts", "Best hits are triple same rank and straight flushes. Pairs, face-card mixes and all-red suits also pay, while misses reduce credits."),
            ("Slot Goal", "There is no real-money betting. The goal is simply to grow credits, hit strong card patterns and set a new best total."),
            ("Tips", "In RuleShift, track suit, color and rank relations together. In Poker Slot, learn the pay table and watch for consistent pattern value rather than pure luck.")
        ]
        for (title, body) in entries {
            content.addArrangedSubview(makeCard(title: title, body: body))
        }
    }

    private func makeCard(title: String, body: String) -> UIView {
        let box = UIView()
        box.backgroundColor = PaPaletteVault.twilightCurtain
        box.layer.cornerRadius = 18

        let tl = UILabel()
        tl.text = title
        tl.font = PaTypographyLoom.roundedFont(18, weight: .heavy)
        tl.textColor = PaPaletteVault.citrineSpark
        tl.translatesAutoresizingMaskIntoConstraints = false

        let bl = UILabel()
        bl.text = body
        bl.numberOfLines = 0
        bl.font = PaTypographyLoom.bodyFont(14)
        bl.textColor = PaPaletteVault.fadedMist
        bl.translatesAutoresizingMaskIntoConstraints = false

        box.addSubview(tl)
        box.addSubview(bl)
        NSLayoutConstraint.activate([
            tl.topAnchor.constraint(equalTo: box.topAnchor, constant: 14),
            tl.leadingAnchor.constraint(equalTo: box.leadingAnchor, constant: 16),
            tl.trailingAnchor.constraint(equalTo: box.trailingAnchor, constant: -16),
            bl.topAnchor.constraint(equalTo: tl.bottomAnchor, constant: 6),
            bl.leadingAnchor.constraint(equalTo: box.leadingAnchor, constant: 16),
            bl.trailingAnchor.constraint(equalTo: box.trailingAnchor, constant: -16),
            bl.bottomAnchor.constraint(equalTo: box.bottomAnchor, constant: -14)
        ])
        return box
    }
}
