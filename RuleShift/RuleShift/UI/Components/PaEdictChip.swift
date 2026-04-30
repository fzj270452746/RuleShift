//
//  PaEdictChip.swift
//  RuleShift
//

import UIKit

final class PaEdictChip: UIView {
    private let titleLabel = UILabel()
    private let durationLabel = UILabel()
    private let pigmentLayer = CAGradientLayer()

    init(edict: PaRuleEdict) {
        super.init(frame: .zero)
        build()
        bind(edict)
    }
    required init?(coder: NSCoder) { fatalError() }

    private func build() {
        layer.cornerRadius = 14
        layer.masksToBounds = false
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.25
        layer.shadowOffset = CGSize(width: 0, height: 3)
        layer.shadowRadius = 5

        pigmentLayer.cornerRadius = 14
        pigmentLayer.startPoint = CGPoint(x: 0, y: 0)
        pigmentLayer.endPoint = CGPoint(x: 1, y: 1)
        layer.insertSublayer(pigmentLayer, at: 0)

        titleLabel.font = PaTypographyLoom.roundedFont(14, weight: .heavy)
        titleLabel.textColor = .white
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(titleLabel)

        durationLabel.font = PaTypographyLoom.roundedFont(11, weight: .semibold)
        durationLabel.textColor = UIColor.white.withAlphaComponent(0.9)
        durationLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(durationLabel)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 6),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            durationLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 2),
            durationLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            durationLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            durationLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -6)
        ])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        pigmentLayer.frame = bounds
        layer.shadowPath = UIBezierPath(roundedRect: bounds, cornerRadius: 14).cgPath
    }

    func bind(_ edict: PaRuleEdict) {
        titleLabel.text = edict.flavor.briefingTitle
        durationLabel.text = "• \(edict.tenureLeft)T"
        let tint = edict.flavor.chromaticLaminate
        pigmentLayer.colors = [tint.cgColor, tint.withAlphaComponent(0.75).cgColor]
    }
}
