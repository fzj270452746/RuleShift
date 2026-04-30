//
//  PaCardFaceTile.swift
//  RuleShift
//

import UIKit

final class PaCardFaceTile: UIControl {
    private(set) var portrayedCard: PaCardKind?
    private let sigilImage = UIImageView()
    private let fallbackLabel = UILabel()
    private let sleeveLayer = CAGradientLayer()
    private var onTouch: ((PaCardKind) -> Void)?

    init() {
        super.init(frame: .zero)
        build()
    }
    required init?(coder: NSCoder) { fatalError() }

    private func build() {
        layer.cornerRadius = 14
        layer.masksToBounds = false
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.35
        layer.shadowRadius = 6
        layer.shadowOffset = CGSize(width: 0, height: 3)

        sleeveLayer.colors = [PaPaletteVault.parchmentCard.cgColor, PaPaletteVault.milkyParch.cgColor]
        sleeveLayer.cornerRadius = 14
        sleeveLayer.startPoint = CGPoint(x: 0, y: 0)
        sleeveLayer.endPoint = CGPoint(x: 1, y: 1)
        layer.insertSublayer(sleeveLayer, at: 0)

        sigilImage.contentMode = .scaleAspectFit
        sigilImage.translatesAutoresizingMaskIntoConstraints = false
        addSubview(sigilImage)

        fallbackLabel.textAlignment = .center
        fallbackLabel.numberOfLines = 2
        fallbackLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(fallbackLabel)

        NSLayoutConstraint.activate([
            sigilImage.topAnchor.constraint(equalTo: topAnchor, constant: 6),
            sigilImage.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 6),
            sigilImage.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -6),
            sigilImage.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -6),
            fallbackLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            fallbackLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])

        addTarget(self, action: #selector(tapped), for: .touchUpInside)
        addTarget(self, action: #selector(squish), for: [.touchDown, .touchDragEnter])
        addTarget(self, action: #selector(releaseTouch), for: [.touchUpInside, .touchDragExit, .touchCancel])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        sleeveLayer.frame = bounds
        layer.shadowPath = UIBezierPath(roundedRect: bounds, cornerRadius: 14).cgPath
    }

    func installCard(_ card: PaCardKind, tapped: ((PaCardKind) -> Void)? = nil) {
        if portrayedCard == card {
            onTouch = tapped
            return
        }

        portrayedCard = card
        onTouch = tapped
        let img = UIImage(named: card.sigilKey)
        if let found = img {
            sigilImage.image = found
            fallbackLabel.isHidden = true
            fallbackLabel.attributedText = nil
        } else {
            sigilImage.image = nil
            fallbackLabel.isHidden = false
            let attr = NSMutableAttributedString()
            attr.append(NSAttributedString(string: card.pipLabel + "\n",
                                           attributes: [
                                            .font: PaTypographyLoom.roundedFont(22, weight: .heavy),
                                            .foregroundColor: card.emblem.ribbonTint]))
            attr.append(NSAttributedString(string: card.emblem.glyphLetter,
                                           attributes: [
                                            .font: UIFont.systemFont(ofSize: 26),
                                            .foregroundColor: card.emblem.ribbonTint]))
            fallbackLabel.attributedText = attr
        }
    }

    func setGlow(_ on: Bool) {
        layer.borderColor = PaPaletteVault.citrineSpark.cgColor
        layer.borderWidth = on ? 3 : 0
    }

    @objc private func tapped() {
        if let c = portrayedCard { onTouch?(c) }
    }
    @objc private func squish() {
        UIView.animate(withDuration: 0.08) { self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95) }
    }
    @objc private func releaseTouch() {
        UIView.animate(withDuration: 0.12) { self.transform = .identity }
    }
}
