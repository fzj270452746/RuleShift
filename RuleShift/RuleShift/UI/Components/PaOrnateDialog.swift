//
//  PaOrnateDialog.swift
//  RuleShift
//

import UIKit

final class PaOrnateDialog: UIViewController {

    struct DialogPerch {
        let caption: String
        let flavor: PaLuminousKnob.KnobFlavor
        let handler: () -> Void
    }

    private let titleText: String
    private let bodyText: String
    private let perches: [DialogPerch]

    private let scrimView = UIView()
    private let craftedPanel = UIView()
    private let panelLayer = CAGradientLayer()

    init(title: String, body: String, perches: [DialogPerch]) {
        self.titleText = title
        self.bodyText = body
        self.perches = perches
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
    }
    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .clear
        scrimView.backgroundColor = UIColor.black.withAlphaComponent(0.55)
        scrimView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrimView)

        craftedPanel.translatesAutoresizingMaskIntoConstraints = false
        craftedPanel.layer.cornerRadius = 24
        craftedPanel.layer.masksToBounds = false
        craftedPanel.layer.shadowColor = UIColor.black.cgColor
        craftedPanel.layer.shadowOpacity = 0.5
        craftedPanel.layer.shadowRadius = 16
        craftedPanel.layer.shadowOffset = CGSize(width: 0, height: 8)
        view.addSubview(craftedPanel)

        panelLayer.colors = [PaPaletteVault.twilightCurtain.cgColor,
                             PaPaletteVault.obsidianBackdrop.cgColor]
        panelLayer.cornerRadius = 24
        panelLayer.masksToBounds = true
        panelLayer.startPoint = CGPoint(x: 0, y: 0)
        panelLayer.endPoint = CGPoint(x: 1, y: 1)
        craftedPanel.layer.insertSublayer(panelLayer, at: 0)

        let titleLabel = UILabel()
        titleLabel.text = titleText
        titleLabel.font = PaTypographyLoom.roundedFont(24, weight: .heavy)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        let bodyLabel = UILabel()
        bodyLabel.text = bodyText
        bodyLabel.font = PaTypographyLoom.bodyFont(15)
        bodyLabel.textColor = PaPaletteVault.fadedMist
        bodyLabel.textAlignment = .center
        bodyLabel.numberOfLines = 0
        bodyLabel.translatesAutoresizingMaskIntoConstraints = false

        let vstack = UIStackView(arrangedSubviews: [titleLabel, bodyLabel])
        vstack.axis = .vertical
        vstack.spacing = 14
        vstack.translatesAutoresizingMaskIntoConstraints = false
        craftedPanel.addSubview(vstack)

        let knobStack = UIStackView()
        knobStack.axis = .vertical
        knobStack.spacing = 12
        knobStack.translatesAutoresizingMaskIntoConstraints = false
        for p in perches {
            let knob = PaLuminousKnob(caption: p.caption, flavor: p.flavor) { [weak self] in
                self?.dismiss(animated: true, completion: p.handler)
            }
            knob.heightAnchor.constraint(equalToConstant: 50).isActive = true
            knobStack.addArrangedSubview(knob)
        }
        craftedPanel.addSubview(knobStack)

        NSLayoutConstraint.activate([
            scrimView.topAnchor.constraint(equalTo: view.topAnchor),
            scrimView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrimView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrimView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            craftedPanel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            craftedPanel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            craftedPanel.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 30),
            craftedPanel.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -30),
            craftedPanel.widthAnchor.constraint(lessThanOrEqualToConstant: 420),
            craftedPanel.widthAnchor.constraint(greaterThanOrEqualToConstant: 280),

            vstack.topAnchor.constraint(equalTo: craftedPanel.topAnchor, constant: 24),
            vstack.leadingAnchor.constraint(equalTo: craftedPanel.leadingAnchor, constant: 20),
            vstack.trailingAnchor.constraint(equalTo: craftedPanel.trailingAnchor, constant: -20),

            knobStack.topAnchor.constraint(equalTo: vstack.bottomAnchor, constant: 20),
            knobStack.leadingAnchor.constraint(equalTo: craftedPanel.leadingAnchor, constant: 20),
            knobStack.trailingAnchor.constraint(equalTo: craftedPanel.trailingAnchor, constant: -20),
            knobStack.bottomAnchor.constraint(equalTo: craftedPanel.bottomAnchor, constant: -24)
        ])

        craftedPanel.transform = CGAffineTransform(scaleX: 0.85, y: 0.85)
        craftedPanel.alpha = 0
        UIView.animate(withDuration: 0.25, delay: 0, options: [.curveEaseOut]) {
            self.craftedPanel.transform = .identity
            self.craftedPanel.alpha = 1
        }
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        panelLayer.frame = craftedPanel.bounds
    }
}
