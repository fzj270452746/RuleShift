//
//  PaAboutScreen.swift
//  RuleShift
//

import UIKit

final class PaAboutScreen: UIViewController {

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = PaPaletteVault.obsidianBackdrop
        let backdrop = PaGradientBackdrop()
        backdrop.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backdrop)
        NSLayoutConstraint.activate([
            backdrop.topAnchor.constraint(equalTo: view.topAnchor),
            backdrop.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            backdrop.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backdrop.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])

        let bar = PaTopBar(title: "About", onBack: { [weak self] in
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

        let title = UILabel()
        title.text = "RuleShift"
        title.font = PaTypographyLoom.roundedFont(32, weight: .heavy)
        title.textColor = .white
        title.textAlignment = .center
        title.translatesAutoresizingMaskIntoConstraints = false

        let sub = UILabel()
        sub.text = "A single-player card game collection featuring the shifting-rule puzzle mode RuleShift and a poker-pattern arcade mode called Poker Slot."
        sub.numberOfLines = 0
        sub.font = PaTypographyLoom.bodyFont(15)
        sub.textColor = PaPaletteVault.fadedMist
        sub.textAlignment = .center
        sub.translatesAutoresizingMaskIntoConstraints = false

        let ver = UILabel()
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0"
        ver.text = "Version \(build)"
        ver.font = PaTypographyLoom.bodyFont(13)
        ver.textColor = PaPaletteVault.fadedMist
        ver.textAlignment = .center
        ver.translatesAutoresizingMaskIntoConstraints = false

        let stack = UIStackView(arrangedSubviews: [title, sub, ver])
        stack.axis = .vertical
        stack.spacing = 14
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30)
        ])
    }
}
