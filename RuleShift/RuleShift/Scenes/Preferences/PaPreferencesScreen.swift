//
//  PaPreferencesScreen.swift
//  RuleShift
//

import UIKit

final class PaPreferencesScreen: UIViewController {

    private let backdrop = PaGradientBackdrop()
    private let tableHost = UIStackView()

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = PaPaletteVault.obsidianBackdrop
        layBackdrop()
        layBar()
        layRows()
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

    private func layBar() {
        let bar = PaTopBar(title: "Preferences", onBack: { [weak self] in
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
    }

    private func layRows() {
        tableHost.axis = .vertical
        tableHost.spacing = 14
        tableHost.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableHost)
        NSLayoutConstraint.activate([
            tableHost.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 80),
            tableHost.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            tableHost.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            tableHost.widthAnchor.constraint(lessThanOrEqualToConstant: 480)
        ])

        let hapticRow = makeToggleRow(title: "Haptic Feedback",
                                      isOn: PaVaultKeeper.shared.hapticFlag) { on in
            PaVaultKeeper.shared.hapticFlag = on
        }
        let soundRow = makeToggleRow(title: "Sound Cues",
                                     isOn: PaVaultKeeper.shared.soundFlag) { on in
            PaVaultKeeper.shared.soundFlag = on
        }
        tableHost.addArrangedSubview(hapticRow)
        tableHost.addArrangedSubview(soundRow)

        let resetBtn = PaLuminousKnob(caption: "Reset Best Scores", flavor: .danger) { [weak self] in
            let dlg = PaOrnateDialog(title: "Reset Best Scores?",
                                     body: "Classic, Sprint and Endless best scores will return to zero.",
                                     perches: [
                                        .init(caption: "Confirm Reset", flavor: .danger, handler: {
                                            PaVaultKeeper.shared.resetAllTallies()
                                        }),
                                        .init(caption: "Cancel", flavor: .subtle, handler: {})
                                     ])
            self?.present(dlg, animated: true)
        }
        resetBtn.heightAnchor.constraint(equalToConstant: 52).isActive = true
        tableHost.addArrangedSubview(resetBtn)
    }

    private func makeToggleRow(title: String, isOn: Bool, onChange: @escaping (Bool) -> Void) -> UIView {
        let host = UIView()
        host.backgroundColor = PaPaletteVault.twilightCurtain
        host.layer.cornerRadius = 16
        host.heightAnchor.constraint(equalToConstant: 56).isActive = true

        let lbl = UILabel()
        lbl.text = title
        lbl.textColor = .white
        lbl.font = PaTypographyLoom.roundedFont(16, weight: .bold)
        lbl.translatesAutoresizingMaskIntoConstraints = false
        host.addSubview(lbl)

        let sw = UISwitch()
        sw.isOn = isOn
        sw.onTintColor = PaPaletteVault.violetHush
        sw.translatesAutoresizingMaskIntoConstraints = false
        host.addSubview(sw)
        sw.addAction(UIAction { _ in onChange(sw.isOn) }, for: .valueChanged)

        NSLayoutConstraint.activate([
            lbl.leadingAnchor.constraint(equalTo: host.leadingAnchor, constant: 16),
            lbl.centerYAnchor.constraint(equalTo: host.centerYAnchor),
            sw.trailingAnchor.constraint(equalTo: host.trailingAnchor, constant: -16),
            sw.centerYAnchor.constraint(equalTo: host.centerYAnchor)
        ])
        return host
    }
}
