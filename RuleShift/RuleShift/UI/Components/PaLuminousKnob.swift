//
//  PaLuminousKnob.swift
//  RuleShift
//

import UIKit

final class PaLuminousKnob: UIControl {
    enum KnobFlavor { case primary, secondary, danger, subtle }

    private let coatLayer = CAGradientLayer()
    private let glyphLabel = UILabel()
    private var knobFlavor: KnobFlavor = .primary
    private var onTouch: (() -> Void)?

    init(caption: String, flavor: KnobFlavor = .primary, onTouch: (() -> Void)? = nil) {
        super.init(frame: .zero)
        self.knobFlavor = flavor
        self.onTouch = onTouch
        configure(caption: caption)
    }

    required init?(coder: NSCoder) { fatalError() }

    private func configure(caption: String) {
        layer.cornerRadius = 18
        layer.masksToBounds = false
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.35
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowRadius = 10

        coatLayer.cornerRadius = 18
        coatLayer.startPoint = CGPoint(x: 0, y: 0)
        coatLayer.endPoint = CGPoint(x: 1, y: 1)
        switch knobFlavor {
        case .primary:   coatLayer.colors = PaPaletteVault.accentGradient()
        case .secondary: coatLayer.colors = [PaPaletteVault.tealTidal.cgColor, PaPaletteVault.jadeWhisper.cgColor]
        case .danger:    coatLayer.colors = PaPaletteVault.warningGradient()
        case .subtle:    coatLayer.colors = [PaPaletteVault.twilightCurtain.cgColor, PaPaletteVault.lacqueredNight.cgColor]
        }
        layer.insertSublayer(coatLayer, at: 0)

        glyphLabel.text = caption
        glyphLabel.textColor = .white
        glyphLabel.textAlignment = .center
        glyphLabel.font = PaTypographyLoom.roundedFont(PaMetricCodex.scale(17), weight: .heavy)
        glyphLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(glyphLabel)
        NSLayoutConstraint.activate([
            glyphLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            glyphLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            glyphLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])

        addTarget(self, action: #selector(tapFired), for: .touchUpInside)
        addTarget(self, action: #selector(squishDown), for: [.touchDown, .touchDragEnter])
        addTarget(self, action: #selector(springBack), for: [.touchUpInside, .touchDragExit, .touchCancel])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        coatLayer.frame = bounds
        layer.shadowPath = UIBezierPath(roundedRect: bounds, cornerRadius: 18).cgPath
    }

    func updateCaption(_ text: String) { glyphLabel.text = text }

    @objc private func tapFired() {
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        onTouch?()
    }

    @objc private func squishDown() {
        UIView.animate(withDuration: 0.08) {
            self.transform = CGAffineTransform(scaleX: 0.96, y: 0.96)
        }
    }

    @objc private func springBack() {
        UIView.animate(withDuration: 0.12) {
            self.transform = .identity
        }
    }
}
