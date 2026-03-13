import ScreenSaver
import AppKit

class SolarOSView: ScreenSaverView {

    // The epoch: count up from this date (Kevin Flynn's last login, 1989)
    // You can change this to any date you want
    private let epoch: Date = {
        var components = DateComponents()
        components.year = 1989
        components.month = 10
        components.day = 28
        components.hour = 0
        components.minute = 0
        components.second = 0
        components.timeZone = TimeZone(identifier: "America/Los_Angeles")
        return Calendar.current.date(from: components)!
    }()

    private var displayTimer: Timer?
    private var centiseconds: Int = 0

    // Tron blue glow color
    private let tronBlue = NSColor(calibratedRed: 0.42, green: 0.75, blue: 0.87, alpha: 1.0)
    private let tronBlueDim = NSColor(calibratedRed: 0.42, green: 0.75, blue: 0.87, alpha: 0.15)

    override init?(frame: NSRect, isPreview: Bool) {
        super.init(frame: frame, isPreview: isPreview)
        self.animationTimeInterval = 1.0 / 60.0
        self.wantsLayer = true
        self.layer?.backgroundColor = NSColor.black.cgColor
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func startAnimation() {
        super.startAnimation()
        centiseconds = 0
        displayTimer = Timer.scheduledTimer(withTimeInterval: 0.01, repeats: true) { [weak self] _ in
            self?.centiseconds = (self?.centiseconds ?? 0) + 1
            if (self?.centiseconds ?? 0) >= 100 {
                self?.centiseconds = 0
            }
        }
    }

    override func stopAnimation() {
        super.stopAnimation()
        displayTimer?.invalidate()
        displayTimer = nil
    }

    override func draw(_ rect: NSRect) {
        // Black background
        NSColor.black.setFill()
        bounds.fill()

        let now = Date()
        let totalSeconds = Int(now.timeIntervalSince(epoch))

        guard totalSeconds >= 0 else { return }

        // Break down into years, months, days, hours, minutes, seconds
        let calendar = Calendar.current
        let components = calendar.dateComponents(
            [.year, .month, .day, .hour, .minute, .second],
            from: epoch,
            to: now
        )

        let years = components.year ?? 0
        let months = components.month ?? 0
        let days = components.day ?? 0
        let hours = components.hour ?? 0
        let minutes = components.minute ?? 0
        let seconds = components.second ?? 0
        let centi = centiseconds

        // Format: YY:MM:DD:HH:MM:SS:CC
        let timeString = String(
            format: "%02d:%02d:%02d:%02d:%02d:%02d:%02d",
            years, months, days, hours, minutes, seconds, centi
        )

        // Font sizing — scale relative to screen width
        let isPreview = bounds.width < 400
        let fontSize: CGFloat = isPreview ? bounds.width * 0.06 : bounds.width * 0.035

        // Use Menlo or Monaco for that terminal/monospaced look
        let font = NSFont(name: "Menlo-Regular", size: fontSize)
            ?? NSFont.monospacedSystemFont(ofSize: fontSize, weight: .regular)

        // Draw the glow layers (simulating CRT bloom)
        drawGlow(timeString, font: font, rect: bounds)

        // Draw the crisp main text on top
        let attributes: [NSAttributedString.Key: Any] = [
            .font: font,
            .foregroundColor: tronBlue,
        ]

        let attrString = NSAttributedString(string: timeString, attributes: attributes)
        let textSize = attrString.size()
        let x = (bounds.width - textSize.width) / 2.0
        let y = (bounds.height - textSize.height) / 2.0
        attrString.draw(at: NSPoint(x: x, y: y))
    }

    private func drawGlow(_ text: String, font: NSFont, rect: NSRect) {
        guard let context = NSGraphicsContext.current?.cgContext else { return }

        // Outer soft glow
        let glowLayers: [(CGFloat, CGFloat)] = [
            (30.0, 0.06),  // wide soft glow
            (15.0, 0.10),  // medium glow
            (6.0,  0.20),  // tight glow
        ]

        for (radius, alpha) in glowLayers {
            let glowColor = NSColor(
                calibratedRed: 0.42, green: 0.75, blue: 0.87, alpha: alpha
            )
            let attributes: [NSAttributedString.Key: Any] = [
                .font: font,
                .foregroundColor: glowColor,
            ]
            let attrString = NSAttributedString(string: text, attributes: attributes)
            let textSize = attrString.size()
            let x = (rect.width - textSize.width) / 2.0
            let y = (rect.height - textSize.height) / 2.0

            context.saveGState()
            context.setShadow(
                offset: .zero,
                blur: radius,
                color: NSColor(calibratedRed: 0.42, green: 0.75, blue: 0.87, alpha: alpha * 2)
                    .cgColor
            )
            attrString.draw(at: NSPoint(x: x, y: y))
            context.restoreGState()
        }
    }

    override func animateOneFrame() {
        setNeedsDisplay(bounds)
    }

    override var hasConfigureSheet: Bool {
        return false
    }

    override var configureSheet: NSWindow? {
        return nil
    }
}
