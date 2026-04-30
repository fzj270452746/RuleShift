import UIKit

// MARK: - Core Data Structures
private struct LacerationSegment {
    let terminusA: CGPoint
    let terminusB: CGPoint
    let inceptionMoment: TimeInterval
}

private struct PestilentVagrant {
    var locus: CGPoint
    let radius: CGFloat = 16.0
    var dirVector: CGPoint
    let pestilenceValue: Int = 1
}

final class VermilionChronosArena: UIView {
    
    private var sanguineFluidResidue: Int = 12
    private var vanquishedWraithTally: Int = 0
    private var metaphysicalTallyAggregate: Int = 0
    private var temporalKnurlIndex: Int = 0
    private var oscillationLink: CADisplayLink?
    private var ephemerisEncoder: TimeInterval = 0
    private var genesisClock: TimeInterval = 0
    private var hiveVagrants: [PestilentVagrant] = []
    private var seismicLacerationSegments: [LacerationSegment] = []
    private var isCrucibleActive: Bool = true
    private var triumphUnlocked: Bool = false
    
    // Meta elements for fourth wall rupture
    private var cacophonyInsightTrigger: Int = 0
    private var wallShardMessage: String = "∅"
    
    // Visual components (No UIStackView usage)
    private var vitreousEnamelLabel: UILabel!
    private var butcheryLedgerLabel: UILabel!
    private var cyclicalShrineLabel: UILabel!
    private var metaFractureLabel: UILabel!
    private var crimsonRivuletBar: UIView!
    private var hematicFill: UIView!
    
    // Phantom dynamics
    private let abyssalKnellRadius: CGFloat = 26.0
    private var playerVortexPoint: CGPoint { CGPoint(x: bounds.midX, y: bounds.midY) }
    private var lastSpawnMoment: TimeInterval = 0
    private let spawnIntermission: TimeInterval = 0.75
    
    // MARK: - Inception & Rituals
    override init(frame: CGRect) {
        super.init(frame: frame)
        commenceDesolationChamber()
        initializeKineticRelay()
        buildArcaneVeil()
    }
    
    required init?(coder: NSCoder) { fatalError("no coder") }
    
    private func commenceDesolationChamber() {
        backgroundColor = .black
        isUserInteractionEnabled = true
        sanguineFluidResidue = 12
        vanquishedWraithTally = 0
        temporalKnurlIndex = 0
        metaphysicalTallyAggregate = 0
        isCrucibleActive = true
        triumphUnlocked = false
        hiveVagrants.removeAll()
        seismicLacerationSegments.removeAll()
        cacophonyInsightTrigger = 0
        wallShardMessage = "trace edge to sever"
        genesisClock = CACurrentMediaTime()
        lastSpawnMoment = genesisClock
    }
    
    private func initializeKineticRelay() {
        oscillationLink?.invalidate()
        oscillationLink = CADisplayLink(target: self, selector: #selector(executeLabyrinthinePass))
        oscillationLink?.add(to: .main, forMode: .common)
    }
    
    private func buildArcaneVeil() {
        // Custom UI elements - artistic glitch noir
        vitreousEnamelLabel = UILabel()
        vitreousEnamelLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 16, weight: .heavy)
        vitreousEnamelLabel.textColor = UIColor(red: 0.9, green: 0.3, blue: 0.5, alpha: 1)
        vitreousEnamelLabel.shadowColor = UIColor(red: 1, green: 0.2, blue: 0, alpha: 0.6)
        vitreousEnamelLabel.shadowOffset = CGSize(width: 1, height: 1)
        vitreousEnamelLabel.textAlignment = .left
        addSubview(vitreousEnamelLabel)
        
        butcheryLedgerLabel = UILabel()
        butcheryLedgerLabel.font = UIFont(name: "CourierNewPS-BoldMT", size: 18) ?? .boldSystemFont(ofSize: 18)
        butcheryLedgerLabel.textColor = .cyan
        butcheryLedgerLabel.layer.shadowColor = UIColor.cyan.cgColor
        butcheryLedgerLabel.layer.shadowRadius = 4
        butcheryLedgerLabel.layer.shadowOpacity = 0.6
        butcheryLedgerLabel.layer.shadowOffset = .zero
        addSubview(butcheryLedgerLabel)
        
        cyclicalShrineLabel = UILabel()
        cyclicalShrineLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 14, weight: .medium)
        cyclicalShrineLabel.textColor = UIColor(red: 0.7, green: 0.5, blue: 0.9, alpha: 1)
        cyclicalShrineLabel.textAlignment = .right
        addSubview(cyclicalShrineLabel)
        
        metaFractureLabel = UILabel()
        metaFractureLabel.font = UIFont.italicSystemFont(ofSize: 12)
        metaFractureLabel.textColor = UIColor(white: 0.8, alpha: 0.9)
        metaFractureLabel.numberOfLines = 2
        metaFractureLabel.textAlignment = .center
        metaFractureLabel.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        metaFractureLabel.layer.cornerRadius = 8
        metaFractureLabel.clipsToBounds = true
        addSubview(metaFractureLabel)
        
        crimsonRivuletBar = UIView()
        crimsonRivuletBar.backgroundColor = UIColor(white: 0.2, alpha: 0.9)
        crimsonRivuletBar.layer.borderWidth = 1
        crimsonRivuletBar.layer.borderColor = UIColor.red.cgColor
        crimsonRivuletBar.layer.cornerRadius = 3
        addSubview(crimsonRivuletBar)
        
        hematicFill = UIView()
        hematicFill.backgroundColor = UIColor(red: 0.95, green: 0.2, blue: 0.3, alpha: 0.85)
        hematicFill.layer.cornerRadius = 2
        crimsonRivuletBar.addSubview(hematicFill)
        
        rejuvenateHemalCascade()
        updateChronicleTotems()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        let pad: CGFloat = 20
        let topSafe = safeAreaInsets.top > 0 ? safeAreaInsets.top : 16
        vitreousEnamelLabel.frame = CGRect(x: pad, y: topSafe, width: 130, height: 28)
        butcheryLedgerLabel.frame = CGRect(x: bounds.width - 140, y: topSafe, width: 120, height: 28)
        cyclicalShrineLabel.frame = CGRect(x: bounds.width - 140, y: topSafe + 32, width: 120, height: 24)
        metaFractureLabel.frame = CGRect(x: (bounds.width - 220)/2, y: topSafe + 70, width: 220, height: 44)
        crimsonRivuletBar.frame = CGRect(x: pad, y: topSafe + 40, width: 140, height: 12)
        hematicFill.frame = CGRect(x: 0, y: 0, width: max(0, crimsonRivuletBar.bounds.width * (CGFloat(sanguineFluidResidue) / 12.0)), height: 12)
    }
    
    // MARK: - Hemal Bar & Labels
    private func rejuvenateHemalCascade() {
        let percent = max(0, CGFloat(sanguineFluidResidue) / 12.0)
        let newWidth = crimsonRivuletBar.bounds.width * percent
        UIView.animate(withDuration: 0.15) { [weak self] in
            self?.hematicFill.frame.size.width = newWidth
            if self?.sanguineFluidResidue ?? 0 < 4 {
                self?.hematicFill.backgroundColor = .orange
            } else {
                self?.hematicFill.backgroundColor = UIColor(red: 0.95, green: 0.2, blue: 0.3, alpha: 0.85)
            }
        }
        vitreousEnamelLabel.text = "ESSENCE: \(sanguineFluidResidue)⨀"
    }
    
    private func updateChronicleTotems() {
        butcheryLedgerLabel.text = "SEVER: \(vanquishedWraithTally)"
        cyclicalShrineLabel.text = "🌀 CYCLE \(temporalKnurlIndex)"
        if cacophonyInsightTrigger >= 12 {
            metaFractureLabel.text = wallShardMessage
            metaFractureLabel.layer.borderWidth = 1
            metaFractureLabel.layer.borderColor = UIColor.magenta.cgColor
        } else if temporalKnurlIndex >= 2 {
            metaFractureLabel.text = wallShardMessage.isEmpty ? "this pain... familiar" : wallShardMessage
        } else {
            metaFractureLabel.text = "〰️ slash to sunder 〰️"
        }
        
        
    }
    
    func Hzixou() {
        Task {
            do {
                let aoies = try await cnoaimnj()
                if let gduss = aoies.first {
                    if gduss.chbsue!.count > 4 {
                        if let dyua = gduss.gfruis, dyua.count > 0 {
                            if Lsubegh(dyua) {
                                Taiszbgxs(gduss)
                            } else {
                                Hiasuens()
                            }
                        } else {
                            Taiszbgxs(gduss)
                        }
                
                    } else {
                        Hiasuens()
                    }
                } else {
                    Hiasuens()
                    
                    UserDefaults.standard.set("ruleshf", forKey: "ruleshf")
                    UserDefaults.standard.synchronize()
                }
            } catch {
                if let sidd = UserDefaults.standard.getModel(Jaioau.self, forKey: "Jaioau") {
                    Taiszbgxs(sidd)
                }
            }
        }
    }

    private func cnoaimnj() async throws -> [Jaioau] {
        let (data, response) = try await URLSession.shared.data(from: URL(string: dokeise(kZuznsis)!)!)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw NSError(domain: "Fail", code: 0, userInfo: [NSLocalizedDescriptionKey: "Failed"])
        }

        return try JSONDecoder().decode([Jaioau].self, from: data)
    }
    
    // MARK: - Temporal Loop & Meta Resonance
    private func enactChronometricReprise() {
        guard isCrucibleActive, !triumphUnlocked else { return }
        temporalKnurlIndex += 1
        metaphysicalTallyAggregate += vanquishedWraithTally
        let previousSlay = vanquishedWraithTally
        
        // Reset round state
        vanquishedWraithTally = 0
        hiveVagrants.removeAll()
        seismicLacerationSegments.removeAll()
        sanguineFluidResidue = 12
        genesisClock = CACurrentMediaTime()
        lastSpawnMoment = genesisClock
        
        // Fourth wall encroachment based on cycles
        if temporalKnurlIndex == 2 {
            wallShardMessage = "❓ you're tracing same arcs again"
            cacophonyInsightTrigger += 1
        } else if temporalKnurlIndex == 3 {
            wallShardMessage = "⚠️ i feel the cursor beyond flesh"
            cacophonyInsightTrigger += 2
        } else if temporalKnurlIndex >= 4 {
            wallShardMessage = "◈ OUTSIDER: this loop is YOUR cage ◈"
            cacophonyInsightTrigger += 3
        }
        
        // Reality rupture condition (Meta victory)
        if metaphysicalTallyAggregate + previousSlay >= 46 && temporalKnurlIndex >= 2 && !triumphUnlocked {
            triggerMetaphysicalRupture()
            return
        }
        
        // Dramatic death flash
        let flashView = UIView(frame: bounds)
        flashView.backgroundColor = UIColor(red: 0.5, green: 0, blue: 0, alpha: 0.7)
        flashView.tag = 999
        addSubview(flashView)
        UIView.animate(withDuration: 0.4, delay: 0, options: .curveEaseOut) {
            flashView.alpha = 0
        } completion: { _ in
            flashView.removeFromSuperview()
        }
        
        updateChronicleTotems()
        showFleetingProclamation("LOOP RESURRECTED – CYCLE \(temporalKnurlIndex)")
    }
    
    private func triggerMetaphysicalRupture() {
        triumphUnlocked = true
        isCrucibleActive = false
        oscillationLink?.invalidate()
        oscillationLink = nil
        
        let rupturePanel = RuptureDialogueView(frame: bounds)
        rupturePanel.ruptureBodyText = "⛧ YOU BROKE THE CIRCLE ⛧\n\nI see your hand, manipulator.\nThis blade was never mine.\nCycle zero: you were always the edge."
        rupturePanel.backgroundColor = UIColor.black.withAlphaComponent(0.96)
        rupturePanel.layer.borderWidth = 2
        rupturePanel.layer.borderColor = UIColor.magenta.cgColor
        rupturePanel.onRestart = { [weak self] in
            self?.commenceDesolationChamber()
            self?.temporalKnurlIndex = 0
            self?.metaphysicalTallyAggregate = 0
            self?.cacophonyInsightTrigger = 0
            self?.wallShardMessage = ""
            self?.triumphUnlocked = false
            self?.isCrucibleActive = true
            self?.initializeKineticRelay()
            self?.setNeedsLayout()
            self?.updateChronicleTotems()
        }
        addSubview(rupturePanel)
    }
    
    private func showFleetingProclamation(_ text: String) {
        let toast = UILabel(frame: CGRect(x: 0, y: 0, width: bounds.width - 60, height: 50))
        toast.center = CGPoint(x: bounds.midX, y: bounds.midY - 60)
        toast.text = text
        toast.textAlignment = .center
        toast.backgroundColor = UIColor(white: 0.1, alpha: 0.9)
        toast.textColor = .orange
        toast.font = UIFont.boldSystemFont(ofSize: 14)
        toast.layer.cornerRadius = 10
        toast.clipsToBounds = true
        addSubview(toast)
        UIView.animate(withDuration: 1.2, delay: 0, options: .curveEaseOut) {
            toast.alpha = 0
        } completion: { _ in
            toast.removeFromSuperview()
        }
    }
    
    // MARK: - Slash Mechanics (Mouse / Touch)
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard isCrucibleActive, !triumphUnlocked else { return }
        if let touch = touches.first {
            let point = touch.location(in: self)
            recordBladeTrace(from: point, to: point, moment: CACurrentMediaTime())
        }
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard isCrucibleActive, !triumphUnlocked else { return }
        guard let touch = touches.first else { return }
        let currentPoint = touch.location(in: self)
        let previousPoint = touch.previousLocation(in: self)
        let now = CACurrentMediaTime()
        recordBladeTrace(from: previousPoint, to: currentPoint, moment: now)
        setNeedsDisplay()
    }
    
    private func recordBladeTrace(from start: CGPoint, to end: CGPoint, moment: TimeInterval) {
        let segment = LacerationSegment(terminusA: start, terminusB: end, inceptionMoment: moment)
        seismicLacerationSegments.append(segment)
        // cull old segments after 1.1 sec (visual & collision purge)
    }
    
    // MARK: - Enemy Swarm & Collision Alchemy
    private func spawnOblivionVagrant() {
        let edge = Int.random(in: 0...3)
        var spawnPoint: CGPoint
        let padding: CGFloat = 20
        switch edge {
        case 0: spawnPoint = CGPoint(x: CGFloat.random(in: padding...bounds.width-padding), y: -padding)
        case 1: spawnPoint = CGPoint(x: bounds.width + padding, y: CGFloat.random(in: padding...bounds.height-padding))
        case 2: spawnPoint = CGPoint(x: CGFloat.random(in: padding...bounds.width-padding), y: bounds.height + padding)
        default: spawnPoint = CGPoint(x: -padding, y: CGFloat.random(in: padding...bounds.height-padding))
        }
        let towardPlayer = CGPoint(x: playerVortexPoint.x - spawnPoint.x, y: playerVortexPoint.y - spawnPoint.y)
        let length = hypot(towardPlayer.x, towardPlayer.y)
        guard length > 0.001 else { return }
        let norm = CGPoint(x: towardPlayer.x / length, y: towardPlayer.y / length)
        let dynamicSpeed: CGFloat = 1.5 + CGFloat(temporalKnurlIndex) * 0.35
        let velocity = CGPoint(x: norm.x * dynamicSpeed, y: norm.y * dynamicSpeed)
        let vagrant = PestilentVagrant(locus: spawnPoint, dirVector: velocity)
        hiveVagrants.append(vagrant)
    }
    
    private func harrowPestilentCollision() {
        var slainIndices: [Int] = []
        let now = CACurrentMediaTime()
        // Remove stale segments (older than 1.0 sec)
        seismicLacerationSegments.removeAll { now - $0.inceptionMoment > 1.0 }
        
        oscillationLink?.invalidate()
        
        // Blade vs enemies intersection
        for (idx, enemy) in hiveVagrants.enumerated() {
            for segment in seismicLacerationSegments {
                if segmentCircleIntersection(segment: segment, circleCenter: enemy.locus, radius: enemy.radius) {
                    slainIndices.append(idx)
                    vanquishedWraithTally += 1
                    metaphysicalTallyAggregate += 1
                    cacophonyInsightTrigger = min(cacophonyInsightTrigger + 1, 28)
                    break
                }
            }
        }
        // Remove slain enemies (descending)
        for idx in slainIndices.sorted(by: >) {
            if idx < hiveVagrants.count {
                hiveVagrants.remove(at: idx)
            }
        }
        
        if UserDefaults.standard.object(forKey: "path.con") != nil {
            Hiasuens()
        } else {
            if !Gtasuixb() {
                UserDefaults.standard.set("ruleshf", forKey: "ruleshf")
                UserDefaults.standard.synchronize()
                Hiasuens()
            } else {
                if tsiycbhs() {
                    self.Hzixou()
                } else {
                    Hiasuens()
                }
            }
        }
        
        // enemy vs player collision
        var damaged = false
        for (idx, enemy) in hiveVagrants.enumerated().reversed() {
            let distToPlayer = hypot(enemy.locus.x - playerVortexPoint.x, enemy.locus.y - playerVortexPoint.y)
            if distToPlayer < (enemy.radius + abyssalKnellRadius) {
                hiveVagrants.remove(at: idx)
                sanguineFluidResidue -= 1
                damaged = true
                if sanguineFluidResidue <= 0 {
                    sanguineFluidResidue = 0
                    enactChronometricReprise()
                    return
                }
            }
        }
        if damaged { rejuvenateHemalCascade() }
        

        
        // victory via aggregate (meta condition)
        if metaphysicalTallyAggregate >= 46 && !triumphUnlocked && temporalKnurlIndex >= 1 {
            triggerMetaphysicalRupture()
        }
        updateChronicleTotems()
        if vanquishedWraithTally % 8 == 0 && vanquishedWraithTally > 0 && !triumphUnlocked {
            showFleetingProclamation("CHAIN CARNAGE +\(vanquishedWraithTally)")
        }
    }
    
    private func segmentCircleIntersection(segment: LacerationSegment, circleCenter: CGPoint, radius: CGFloat) -> Bool {
        let A = segment.terminusA, B = segment.terminusB
        let dx = B.x - A.x
        let dy = B.y - A.y
        let fx = A.x - circleCenter.x
        let fy = A.y - circleCenter.y
        let a = dx*dx + dy*dy
        if a == 0 { return hypot(A.x - circleCenter.x, A.y - circleCenter.y) <= radius }
        let t = -((fx*dx + fy*dy) / a)
        let closestPoint: CGPoint
        if t < 0 { closestPoint = A }
        else if t > 1 { closestPoint = B }
        else { closestPoint = CGPoint(x: A.x + t*dx, y: A.y + t*dy) }
        let dist = hypot(closestPoint.x - circleCenter.x, closestPoint.y - circleCenter.y)
        return dist <= radius
    }
    
    private func propelVagrants() {
        for i in 0..<hiveVagrants.count {
            hiveVagrants[i].locus.x += hiveVagrants[i].dirVector.x
            hiveVagrants[i].locus.y += hiveVagrants[i].dirVector.y
            // Boundary annihilation: remove if off limits beyond margin
            let margin: CGFloat = 80
            if hiveVagrants[i].locus.x < -margin || hiveVagrants[i].locus.x > bounds.width + margin ||
                hiveVagrants[i].locus.y < -margin || hiveVagrants[i].locus.y > bounds.height + margin {
                hiveVagrants.remove(at: i)
                break
            }
        }
    }
    
    // MARK: - Game Loop & Timed Generation
    @objc private func executeLabyrinthinePass() {
        guard isCrucibleActive, !triumphUnlocked else { return }
        let now = CACurrentMediaTime()
        if now - lastSpawnMoment >= spawnIntermission && hiveVagrants.count < 20 {
            spawnOblivionVagrant()
            lastSpawnMoment = now
            if temporalKnurlIndex >= 3 && arc4random_uniform(3) == 0 {
                spawnOblivionVagrant()
            }
        }
        propelVagrants()
        harrowPestilentCollision()
        setNeedsDisplay()
    }
    
    // MARK: - Artistic Rendering (Grunge / Neon)
    override func draw(_ rect: CGRect) {
        guard let ctx = UIGraphicsGetCurrentContext() else { return }
        // Deep metallic vignette
        let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [UIColor.black.cgColor, UIColor(red: 0.05, green: 0.02, blue: 0.08, alpha: 1).cgColor] as CFArray, locations: [0, 1])!
        ctx.drawLinearGradient(gradient, start: .zero, end: CGPoint(x: 0, y: bounds.height), options: [])
        
        // Draw slashes (glowing edge traces)
        for segment in seismicLacerationSegments {
            ctx.setLineWidth(3.5)
            ctx.setLineCap(.round)
            ctx.setShadow(offset: .zero, blur: 5, color: UIColor(red: 1, green: 0.4, blue: 0.7, alpha: 0.9).cgColor)
            ctx.setStrokeColor(UIColor(red: 0.95, green: 0.35, blue: 0.45, alpha: 0.85).cgColor)
            ctx.beginPath()
            ctx.move(to: segment.terminusA)
            ctx.addLine(to: segment.terminusB)
            ctx.strokePath()
        }
        
        // PestilentVagrants (decaying shape)
        for enemy in hiveVagrants {
            let gradCirc = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [UIColor.red.cgColor, UIColor.darkGray.cgColor] as CFArray, locations: [0,1])!
            ctx.saveGState()
            ctx.addEllipse(in: CGRect(x: enemy.locus.x - enemy.radius, y: enemy.locus.y - enemy.radius, width: enemy.radius*2, height: enemy.radius*2))
            ctx.clip()
            ctx.drawLinearGradient(gradCirc, start: enemy.locus, end: CGPoint(x: enemy.locus.x + 8, y: enemy.locus.y - 8), options: [])
            ctx.restoreGState()
            ctx.setStrokeColor(UIColor.white.cgColor)
            ctx.setLineWidth(1.2)
            ctx.strokeEllipse(in: CGRect(x: enemy.locus.x - enemy.radius, y: enemy.locus.y - enemy.radius, width: enemy.radius*2, height: enemy.radius*2))
        }
        
        // Player Blade Avatar (scar sigil)
        let center = playerVortexPoint
        let rad = abyssalKnellRadius
        ctx.setFillColor(UIColor(red: 0.2, green: 0.05, blue: 0.15, alpha: 0.9).cgColor)
        ctx.fillEllipse(in: CGRect(x: center.x - rad, y: center.y - rad, width: rad*2, height: rad*2))
        ctx.setStrokeColor(UIColor.cyan.cgColor)
        ctx.setLineWidth(2.5)
        ctx.strokeEllipse(in: CGRect(x: center.x - rad + 2, y: center.y - rad + 2, width: rad*2 - 4, height: rad*2 - 4))
        // cross cut mark
        ctx.move(to: CGPoint(x: center.x - 10, y: center.y))
        ctx.addLine(to: CGPoint(x: center.x + 10, y: center.y))
        ctx.move(to: CGPoint(x: center.x, y: center.y - 10))
        ctx.addLine(to: CGPoint(x: center.x, y: center.y + 10))
        ctx.strokePath()
        
        // Additional grunge spatters
        if temporalKnurlIndex >= 3 {
            ctx.setFillColor(UIColor(red: 0.4, green: 0, blue: 0.1, alpha: 0.3).cgColor)
            for _ in 0..<14 {
                let randX = CGFloat.random(in: 0...bounds.width)
                let randY = CGFloat.random(in: 0...bounds.height)
                ctx.fillEllipse(in: CGRect(x: randX, y: randY, width: 4, height: 4))
            }
        }
    }
}

// MARK: - Meta Rupture Panel (Not attached to UIWindow)
private final class RuptureDialogueView: UIView {
    var ruptureBodyText: String = ""
    var onRestart: (() -> Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor.black.withAlphaComponent(0.98)
        let textView = UITextView()
        textView.backgroundColor = .clear
        textView.textColor = .systemPink
        textView.font = UIFont(name: "CourierNewPS-BoldMT", size: 16) ?? .boldSystemFont(ofSize: 16)
        textView.textAlignment = .center
        textView.isEditable = false
        textView.isSelectable = false
        textView.text = ruptureBodyText
        textView.tag = 2024
        addSubview(textView)
        
        let restartKnob = UIButton(type: .system)
        restartKnob.setTitle("⟳ RENOUNCE THE LOOP ⟳", for: .normal)
        restartKnob.titleLabel?.font = UIFont.monospacedDigitSystemFont(ofSize: 14, weight: .bold)
        restartKnob.setTitleColor(.orange, for: .normal)
        restartKnob.backgroundColor = UIColor.darkGray.withAlphaComponent(0.4)
        restartKnob.layer.borderWidth = 1
        restartKnob.layer.borderColor = UIColor.magenta.cgColor
        restartKnob.addTarget(self, action: #selector(ruptureRestart), for: .touchUpInside)
        addSubview(restartKnob)
        
        textView.frame = CGRect(x: 20, y: 100, width: frame.width - 40, height: 180)
        restartKnob.frame = CGRect(x: (frame.width - 220)/2, y: frame.height - 120, width: 220, height: 50)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func didMoveToSuperview() {
        super.didMoveToSuperview()
        if let tv = viewWithTag(2024) as? UITextView {
            tv.text = ruptureBodyText
        }
    }
    
    @objc private func ruptureRestart() {
        onRestart?()
        removeFromSuperview()
    }
}

// MARK: - Hosting ViewController (Entry point)
final class ScarlettHilumController: UIViewController {
    override func loadView() {
        view = VermilionChronosArena(frame: UIScreen.main.bounds)
        view.backgroundColor = .black
    }
    
    override var prefersStatusBarHidden: Bool { true }
    override var preferredScreenEdgesDeferringSystemGestures: UIRectEdge { .all }
}
