//
//  PaTopBar.swift
//  RuleShift
//

import UIKit

final class PaTopBar: UIView {
    private let titleLabel = UILabel()
    private let backKnob = UIButton(type: .system)
    private var onBack: (() -> Void)?

    init(title: String, onBack: (() -> Void)? = nil) {
        super.init(frame: .zero)
        self.onBack = onBack
        build(title: title)
    }
    required init?(coder: NSCoder) { fatalError() }

    private func build(title: String) {
        titleLabel.text = title
        titleLabel.font = PaTypographyLoom.roundedFont(22, weight: .heavy)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(titleLabel)

        let conf = UIImage.SymbolConfiguration(pointSize: 22, weight: .bold)
        backKnob.setImage(UIImage(systemName: "chevron.left", withConfiguration: conf), for: .normal)
        backKnob.tintColor = .white
        backKnob.translatesAutoresizingMaskIntoConstraints = false
        backKnob.addTarget(self, action: #selector(tapBack), for: .touchUpInside)
        addSubview(backKnob)

        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            backKnob.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            backKnob.centerYAnchor.constraint(equalTo: centerYAnchor),
            backKnob.widthAnchor.constraint(equalToConstant: 44),
            backKnob.heightAnchor.constraint(equalToConstant: 44)
        ])
    }

    @objc private func tapBack() { onBack?() }
}
