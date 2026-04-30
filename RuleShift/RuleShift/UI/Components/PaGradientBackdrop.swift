//
//  PaGradientBackdrop.swift
//  RuleShift
//

import UIKit

final class PaGradientBackdrop: UIView {
    private let silkLayer = CAGradientLayer()

    init(colors: [CGColor] = PaPaletteVault.gradientPanels()) {
        super.init(frame: .zero)
        silkLayer.colors = colors
        silkLayer.startPoint = CGPoint(x: 0, y: 0)
        silkLayer.endPoint = CGPoint(x: 1, y: 1)
        layer.addSublayer(silkLayer)
        isUserInteractionEnabled = false
    }

    required init?(coder: NSCoder) { fatalError() }

    override func layoutSubviews() {
        super.layoutSubviews()
        silkLayer.frame = bounds
    }
}
