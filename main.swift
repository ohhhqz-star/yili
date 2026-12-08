import Cocoa

// MARK: - 基础数据

struct Trigram {
    let num: Int
    let name: String
    let lines: [Int] // 自下而上，1 阳 0 阴
    static let all: [Trigram] = [
        Trigram(num: 1, name: "乾", lines: [1, 1, 1]),
        Trigram(num: 2, name: "兑", lines: [1, 1, 0]),
        Trigram(num: 3, name: "离", lines: [1, 0, 1]),
        Trigram(num: 4, name: "震", lines: [1, 0, 0]),
        Trigram(num: 5, name: "巽", lines: [0, 1, 1]),
        Trigram(num: 6, name: "坎", lines: [0, 1, 0]),
        Trigram(num: 7, name: "艮", lines: [0, 0, 1]),
        Trigram(num: 8, name: "坤", lines: [0, 0, 0]),
    ]
    static func by(num: Int) -> Trigram { all[num - 1] }
    static func by(lines: [Int]) -> Trigram { all.first { $0.lines == lines }! }
}

struct Hexagram {
    let upper: Int
    let lower: Int
    let name: String
    let slug: String
}

let hexagrams: [Hexagram] = [
    .init(upper: 1, lower: 1, name: "乾为天", slug: "qian"),
    .init(upper: 8, lower: 8, name: "坤为地", slug: "kun"),
    .init(upper: 6, lower: 4, name: "水雷屯", slug: "zhun"),
    .init(upper: 7, lower: 6, name: "山水蒙", slug: "meng"),
    .init(upper: 6, lower: 1, name: "水天需", slug: "xu"),
    .init(upper: 1, lower: 6, name: "天水讼", slug: "song"),
    .init(upper: 8, lower: 6, name: "地水师", slug: "shi"),
    .init(upper: 6, lower: 8, name: "水地比", slug: "bi"),
    .init(upper: 5, lower: 1, name: "风天小畜", slug: "xiao-xu"),
    .init(upper: 1, lower: 2, name: "天泽履", slug: "lu"),
    .init(upper: 8, lower: 1, name: "地天泰", slug: "tai"),
    .init(upper: 1, lower: 8, name: "天地否", slug: "pi"),
    .init(upper: 1, lower: 3, name: "天火同人", slug: "tong-ren"),
    .init(upper: 3, lower: 1, name: "火天大有", slug: "da-you"),
    .init(upper: 8, lower: 7, name: "地山谦", slug: "qian1"),
    .init(upper: 4, lower: 8, name: "雷地豫", slug: "yu"),
    .init(upper: 2, lower: 4, name: "泽雷随", slug: "sui"),
    .init(upper: 7, lower: 5, name: "山风蛊", slug: "gu"),
    .init(upper: 8, lower: 2, name: "地泽临", slug: "lin"),
    .init(upper: 5, lower: 8, name: "风地观", slug: "guan"),
    .init(upper: 3, lower: 4, name: "火雷噬嗑", slug: "shi-he"),
    .init(upper: 7, lower: 3, name: "山火贲", slug: "bi1"),
    .init(upper: 7, lower: 8, name: "山地剥", slug: "bo"),
    .init(upper: 8, lower: 4, name: "地雷复", slug: "fu"),
    .init(upper: 1, lower: 4, name: "天雷无妄", slug: "wu-wang"),
    .init(upper: 7, lower: 1, name: "山天大畜", slug: "da-xu"),
    .init(upper: 7, lower: 4, name: "山雷颐", slug: "yi"),
    .init(upper: 2, lower: 5, name: "泽风大过", slug: "da-guo"),
    .init(upper: 6, lower: 6, name: "坎为水", slug: "kan"),
    .init(upper: 3, lower: 3, name: "离为火", slug: "li"),
    .init(upper: 2, lower: 7, name: "泽山咸", slug: "xian"),
    .init(upper: 4, lower: 5, name: "雷风恒", slug: "heng"),
    .init(upper: 1, lower: 7, name: "天山遁", slug: "dun"),
    .init(upper: 4, lower: 1, name: "雷天大壮", slug: "da-zhuang"),
    .init(upper: 3, lower: 8, name: "火地晋", slug: "jin"),
    .init(upper: 8, lower: 3, name: "地火明夷", slug: "ming-yi"),
    .init(upper: 5, lower: 3, name: "风火家人", slug: "jia-ren"),
    .init(upper: 3, lower: 2, name: "火泽睽", slug: "kui"),
    .init(upper: 6, lower: 7, name: "水山蹇", slug: "jian"),
    .init(upper: 4, lower: 6, name: "雷水解", slug: "jie"),
    .init(upper: 7, lower: 2, name: "山泽损", slug: "sun"),
    .init(upper: 5, lower: 4, name: "风雷益", slug: "yi1"),
    .init(upper: 2, lower: 1, name: "泽天夬", slug: "guai"),
    .init(upper: 1, lower: 5, name: "天风姤", slug: "gou"),
    .init(upper: 2, lower: 8, name: "泽地萃", slug: "cui"),
    .init(upper: 8, lower: 5, name: "地风升", slug: "sheng"),
    .init(upper: 2, lower: 6, name: "泽水困", slug: "kun1"),
    .init(upper: 6, lower: 5, name: "水风井", slug: "jing"),
    .init(upper: 2, lower: 3, name: "泽火革", slug: "ge"),
    .init(upper: 3, lower: 5, name: "火风鼎", slug: "ding"),
    .init(upper: 4, lower: 4, name: "震为雷", slug: "zhen"),
    .init(upper: 7, lower: 7, name: "艮为山", slug: "gen"),
    .init(upper: 5, lower: 7, name: "风山渐", slug: "jian1"),
    .init(upper: 4, lower: 2, name: "雷泽归妹", slug: "gui-mei"),
    .init(upper: 4, lower: 3, name: "雷火丰", slug: "feng"),
    .init(upper: 3, lower: 7, name: "火山旅", slug: "lu1"),
    .init(upper: 5, lower: 5, name: "巽为风", slug: "xun"),
    .init(upper: 2, lower: 2, name: "兑为泽", slug: "dui"),
    .init(upper: 5, lower: 6, name: "风水涣", slug: "huan"),
    .init(upper: 6, lower: 2, name: "水泽节", slug: "jie1"),
    .init(upper: 5, lower: 2, name: "风泽中孚", slug: "zhong-fu"),
    .init(upper: 4, lower: 7, name: "雷山小过", slug: "xiao-guo"),
    .init(upper: 6, lower: 3, name: "水火既济", slug: "ji-ji"),
    .init(upper: 3, lower: 6, name: "火水未济", slug: "wei-ji"),
]

func hexagram(upper: Int, lower: Int) -> Hexagram {
    hexagrams.first { $0.upper == upper && $0.lower == lower }!
}

// MARK: - 农历与起卦

enum Lunar {
    static let monthNames = ["", "正月", "二月", "三月", "四月", "五月", "六月", "七月", "八月", "九月", "十月", "冬月", "腊月"]
    static let dayTens = ["初", "十", "廿", "三"]
    static let dayOnes = ["", "一", "二", "三", "四", "五", "六", "七", "八", "九", "十"]
    static let gan = ["甲", "乙", "丙", "丁", "戊", "己", "庚", "辛", "壬", "癸"]
    static let zhi = ["子", "丑", "寅", "卯", "辰", "巳", "午", "未", "申", "酉", "戌", "亥"]

    static func monthName(_ m: Int, leap: Bool) -> String {
        (leap ? "闰" : "") + monthNames[max(1, min(12, m))]
    }

    static func dayName(_ d: Int) -> String {
        if d == 10 { return "初十" }
        if d == 20 { return "二十" }
        if d == 30 { return "三十" }
        return dayTens[d / 10] + dayOnes[d % 10]
    }
}

struct Divination {
    let lunarYearText: String
    let lunarDateText: String
    let shichenText: String
    let benName: String
    let benUpper: Trigram
    let benLower: Trigram
    let benLines: [Int]
    let huName: String
    let huUpper: Trigram
    let huLower: Trigram
    let bianName: String
    let bianUpper: Trigram
    let bianLower: Trigram
    let movingIndex: Int
    let movingText: String
    let tiName: String
    let yongName: String
    let slug: String

    static func compute(at date: Date) -> Divination {
        var cal = Calendar(identifier: .chinese)
        cal.timeZone = .current
        let c = cal.dateComponents([.year, .month, .day, .isLeapMonth], from: date)
        let cycleYear = c.year ?? 1
        let month = c.month ?? 1
        let day = c.day ?? 1
        let leap = c.isLeapMonth ?? false

        let g = Calendar.current.dateComponents([.hour], from: date).hour ?? 0
        let zhiIndex = ((g + 1) / 2) % 12
        let hourNum = zhiIndex + 1

        let yearNum = (cycleYear - 1) % 12 + 1
        let sum = yearNum + month + day
        let upperNum = (sum - 1) % 8 + 1
        let lowerNum = (sum + hourNum - 1) % 8 + 1
        let moving = (sum + hourNum - 1) % 6 + 1

        let upper = Trigram.by(num: upperNum)
        let lower = Trigram.by(num: lowerNum)
        let ben = hexagram(upper: upperNum, lower: lowerNum)
        let lines = lower.lines + upper.lines

        let huLower = Trigram.by(lines: [lines[1], lines[2], lines[3]])
        let huUpper = Trigram.by(lines: [lines[2], lines[3], lines[4]])
        let hu = hexagram(upper: huUpper.num, lower: huLower.num)

        var bianLines = lines
        bianLines[moving - 1] = bianLines[moving - 1] == 1 ? 0 : 1
        let bianLower = Trigram.by(lines: Array(bianLines[0...2]))
        let bianUpper = Trigram.by(lines: Array(bianLines[3...5]))
        let bian = hexagram(upper: bianUpper.num, lower: bianLower.num)

        let posNames = ["初", "二", "三", "四", "五", "上"]
        let yinYang = lines[moving - 1] == 1 ? "九" : "六"
        let movingText: String
        if moving == 1 { movingText = "初" + yinYang }
        else if moving == 6 { movingText = "上" + yinYang }
        else { movingText = yinYang + posNames[moving - 1] }

        let ti: Trigram = moving >= 4 ? lower : upper
        let yong: Trigram = moving >= 4 ? upper : lower

        let ganZhi = Lunar.gan[(cycleYear - 1) % 10] + Lunar.zhi[(cycleYear - 1) % 12]

        return Divination(
            lunarYearText: ganZhi + "年",
            lunarDateText: Lunar.monthName(month, leap: leap) + Lunar.dayName(day),
            shichenText: Lunar.zhi[zhiIndex] + "时",
            benName: ben.name, benUpper: upper, benLower: lower, benLines: lines,
            huName: hu.name, huUpper: huUpper, huLower: huLower,
            bianName: bian.name, bianUpper: bianUpper, bianLower: bianLower,
            movingIndex: moving, movingText: movingText,
            tiName: ti.name, yongName: yong.name,
            slug: ben.slug
        )
    }

    var detailURL: URL { URL(string: "https://ctext.org/book-of-changes/\(slug)/zh")! }
}

// MARK: - 卦象绘制

func drawLines(_ lines: [Int], in rect: NSRect, moving: Int = -1, color: NSColor, alpha: CGFloat = 1, scale: CGFloat = 1) {
    let count = lines.count
    let thickness: CGFloat = rect.height * 0.055
    let gap = (rect.height - CGFloat(count) * thickness) / CGFloat(count - 1)
    let width = rect.width * scale
    let x = rect.midX - width / 2
    for i in 0..<count {
        let y = rect.minY + CGFloat(i) * (thickness + gap)
        let c = (i + 1 == moving) ? NSColor.systemOrange : color
        c.withAlphaComponent(alpha).setFill()
        if lines[i] == 1 {
            NSBezierPath(roundedRect: NSRect(x: x, y: y, width: width, height: thickness),
                         xRadius: thickness / 2, yRadius: thickness / 2).fill()
        } else {
            let seg = (width - thickness * 2.2) / 2
            NSBezierPath(roundedRect: NSRect(x: x, y: y, width: seg, height: thickness),
                         xRadius: thickness / 2, yRadius: thickness / 2).fill()
            NSBezierPath(roundedRect: NSRect(x: x + width - seg, y: y, width: seg, height: thickness),
                         xRadius: thickness / 2, yRadius: thickness / 2).fill()
        }
    }
}

class HexagramView: NSView {
    var lines: [Int] = [1, 1, 1, 0, 0, 0]
    var moving: Int = -1
    override func draw(_ dirtyRect: NSRect) {
        drawLines(lines, in: bounds.insetBy(dx: 2, dy: 2), moving: moving, color: .labelColor)
    }
}

class CastingView: NSView {
    var lines: [Int] = [1, 1, 1, 0, 0, 0]
    var progress: CGFloat = 0 { didSet { needsDisplay = true } }
    override func draw(_ dirtyRect: NSRect) {
        let n = lines.count
        let thickness: CGFloat = bounds.height * 0.05
        let gap = (bounds.height - CGFloat(n) * thickness) / CGFloat(n - 1)
        for i in 0..<n {
            let t = max(0, min(1, (progress - CGFloat(i) * 0.13) / 0.24))
            let e = 1 - pow(1 - t, 3)
            let y = bounds.minY + CGFloat(i) * (thickness + gap)
            let w = bounds.width * e
            let x = bounds.midX - w / 2
            guard e > 0.01 else { continue }
            NSColor.labelColor.withAlphaComponent(0.15 + 0.85 * e).setFill()
            if lines[i] == 1 {
                NSBezierPath(roundedRect: NSRect(x: x, y: y, width: w, height: thickness),
                             xRadius: thickness / 2, yRadius: thickness / 2).fill()
            } else {
                let seg = max(0, (w - thickness * 2.2) / 2)
                NSBezierPath(roundedRect: NSRect(x: x, y: y, width: seg, height: thickness),
                             xRadius: thickness / 2, yRadius: thickness / 2).fill()
                NSBezierPath(roundedRect: NSRect(x: x + w - seg, y: y, width: seg, height: thickness),
                             xRadius: thickness / 2, yRadius: thickness / 2).fill()
            }
        }
    }
}

// MARK: - 仙人、玻璃面板

final class ImmortalView: NSView {
    var onTap: (() -> Void)?
    private var hover = false { didSet { needsDisplay = true } }
    private var phase: CGFloat = 0
    private var breathTimer: Timer?
    private var tracking: NSTrackingArea?
    private let art: NSImage? = {
        guard let url = Bundle.main.url(forResource: "immortal", withExtension: "png") else { return nil }
        return NSImage(contentsOf: url)
    }()

    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        wantsLayer = true
        breathTimer = Timer.scheduledTimer(withTimeInterval: 1.0 / 24.0, repeats: true) { [weak self] _ in
            guard let self else { return }
            self.phase += 0.04
            self.needsDisplay = true
        }
        RunLoop.main.add(breathTimer!, forMode: .common)
    }

    required init?(coder: NSCoder) { fatalError() }
    deinit { breathTimer?.invalidate() }

    override func updateTrackingAreas() {
        super.updateTrackingAreas()
        if let t = tracking { removeTrackingArea(t) }
        let t = NSTrackingArea(rect: bounds, options: [.mouseEnteredAndExited, .activeAlways], owner: self, userInfo: nil)
        addTrackingArea(t)
        tracking = t
    }

    override func resetCursorRects() { addCursorRect(bounds, cursor: .pointingHand) }
    override func mouseEntered(with event: NSEvent) { hover = true }
    override func mouseExited(with event: NSEvent) { hover = false }
    override func mouseDown(with event: NSEvent) { onTap?() }
    override var mouseDownCanMoveWindow: Bool { false }

    override func draw(_ dirtyRect: NSRect) {
        let bob = sin(phase) * 1.4
        let scale: CGFloat = hover ? 1.02 : 1.0
        guard let art else {
            NSColor.secondaryLabelColor.setFill()
            NSBezierPath(ovalIn: bounds.insetBy(dx: 70, dy: 20)).fill()
            return
        }
        let fit = bounds.insetBy(dx: 4, dy: 3)
        let aspect = art.size.width / art.size.height
        var h = fit.height * scale
        var w = h * aspect
        if w > fit.width { w = fit.width * scale; h = w / aspect }
        let rect = NSRect(x: bounds.midX - w / 2, y: bounds.midY - h / 2 + bob, width: w, height: h)
        art.draw(in: rect, from: NSRect(origin: .zero, size: art.size), operation: .sourceOver,
                 fraction: 1, respectFlipped: true, hints: [.interpolation: NSImageInterpolation.high])
    }
}

final class GlassView: NSVisualEffectView {
}

// 玻璃质感画在普通图层上：放在毛玻璃材质之上，不被 vibrancy 去饱和
final class GlassOverlayView: NSView {
    private static let frost: NSImage = {
        let side: CGFloat = 96
        let img = NSImage(size: NSSize(width: side, height: side))
        img.lockFocus()
        for _ in 0..<1800 {
            let x = CGFloat.random(in: 0..<side)
            let y = CGFloat.random(in: 0..<side)
            let a = CGFloat.random(in: 0.015...0.04)
            (Bool.random() ? NSColor.white : NSColor.black).withAlphaComponent(a).setFill()
            NSRect(x: x, y: y, width: 1, height: 1).fill()
        }
        img.unlockFocus()
        return img
    }()

    override func draw(_ dirtyRect: NSRect) {
        let path = NSBezierPath(roundedRect: bounds.insetBy(dx: 0.5, dy: 0.5), xRadius: 16, yRadius: 16)
        NSGraphicsContext.saveGraphicsState()
        path.addClip()

        // 冷调色偏：顶部几乎透明，底部略沉，模拟玻璃厚度
        let topTint = NSColor(srgbRed: 0.90, green: 0.94, blue: 1.0, alpha: 0.10)
        let bottomTint = NSColor(srgbRed: 0.76, green: 0.82, blue: 0.95, alpha: 0.28)
        if let g = NSGradient(starting: topTint, ending: bottomTint) {
            g.draw(in: path, angle: -90)
        }

        // 顶部苹果式高光
        if let s = NSGradient(colors: [NSColor.white.withAlphaComponent(0.24), NSColor.white.withAlphaComponent(0.0)]) {
            s.draw(in: NSRect(x: 0, y: bounds.height * 0.45, width: bounds.width, height: bounds.height * 0.55), angle: -90)
        }

        // 左上柔光
        if let rg = NSGradient(colors: [NSColor.white.withAlphaComponent(0.22), NSColor.white.withAlphaComponent(0.0)]) {
            rg.draw(in: path, relativeCenterPosition: NSPoint(x: -0.55, y: 0.30))
        }

        NSColor(patternImage: Self.frost).setFill()
        path.fill()

        // 底部内阴影，托出圆角与厚度
        if let b = NSGradient(colors: [NSColor.black.withAlphaComponent(0.0), NSColor.black.withAlphaComponent(0.08)]) {
            b.draw(in: NSRect(x: 0, y: 0, width: bounds.width, height: 22), angle: -90)
        }
        NSGraphicsContext.restoreGraphicsState()

        // 上缘亮边、下缘暗边 + 整体细边
        NSGraphicsContext.saveGraphicsState()
        NSBezierPath(rect: NSRect(x: 0, y: bounds.height / 2, width: bounds.width, height: bounds.height / 2)).addClip()
        NSColor.white.withAlphaComponent(0.90).setStroke()
        path.lineWidth = 1
        path.stroke()
        NSGraphicsContext.restoreGraphicsState()

        NSGraphicsContext.saveGraphicsState()
        NSBezierPath(rect: NSRect(x: 0, y: 0, width: bounds.width, height: bounds.height / 2)).addClip()
        NSColor.black.withAlphaComponent(0.10).setStroke()
        path.lineWidth = 1
        path.stroke()
        NSGraphicsContext.restoreGraphicsState()

        NSColor.white.withAlphaComponent(0.25).setStroke()
        path.lineWidth = 1
        path.stroke()
    }
}

final class GlassPanel: NSPanel {
    override var canBecomeKey: Bool { true }
    override var canBecomeMain: Bool { false }
}

final class PopoverController: NSViewController {
    private let W: CGFloat = 230
    private let H: CGFloat = 190

    private var lunarYearLabel = NSTextField(labelWithString: "")
    private var lunarDateLabel = NSTextField(labelWithString: "")
    private var timeLine = NSTextField(labelWithString: "")
    private var pet = ImmortalView()
    private var castingView = CastingView()
    private var smallTime = NSTextField(labelWithString: "")
    private var smallLunar = NSTextField(labelWithString: "")
    private var hexView = HexagramView()
    private var titleLabel = NSTextField(labelWithString: "")
    private var subLabel = NSTextField(labelWithString: "")
    private var huLabel = NSTextField(labelWithString: "")
    private var bianLabel = NSTextField(labelWithString: "")
    private var tiLabel = NSTextField(labelWithString: "")
    private var copyButton = NSButton()
    private var searchButton = NSButton()

    private var cast: Divination?
    private var castDate: Date?
    private var animTimer: Timer?
    private var clockTimer: Timer?
    private var copyResetTimer: Timer?
    private var animStart = Date()

    private var idleViews: [NSView] { [lunarYearLabel, lunarDateLabel, timeLine, pet] }
    private var resultViews: [NSView] { [smallTime, smallLunar, hexView, titleLabel, subLabel, huLabel, bianLabel, tiLabel, copyButton, searchButton] }

    override func loadView() {
        preferredContentSize = NSSize(width: W, height: H)
        let v = GlassView(frame: NSRect(x: 0, y: 0, width: W, height: H))
        v.material = .popover
        v.blendingMode = .behindWindow
        v.state = .active
        v.wantsLayer = true
        v.layer?.cornerRadius = 16
        v.layer?.masksToBounds = true
        view = v

        let overlay = GlassOverlayView(frame: NSRect(x: 0, y: 0, width: W, height: H))
        v.addSubview(overlay)

        lunarYearLabel.font = .systemFont(ofSize: 10.5)
        lunarYearLabel.textColor = .tertiaryLabelColor
        lunarYearLabel.alignment = .center
        lunarYearLabel.frame = NSRect(x: 0, y: 162, width: W, height: 12)
        v.addSubview(lunarYearLabel)

        let base = NSFont.systemFont(ofSize: 24, weight: .medium)
        let serif = base.fontDescriptor.withDesign(.serif) ?? base.fontDescriptor
        lunarDateLabel.font = NSFont(descriptor: serif, size: 24)
        lunarDateLabel.alignment = .center
        lunarDateLabel.frame = NSRect(x: 0, y: 124, width: W, height: 34)
        v.addSubview(lunarDateLabel)

        timeLine.font = .systemFont(ofSize: 9.5)
        timeLine.textColor = .secondaryLabelColor
        timeLine.alignment = .center
        timeLine.frame = NSRect(x: 0, y: 108, width: W, height: 12)
        v.addSubview(timeLine)

        pet.frame = NSRect(x: 20, y: 2, width: 190, height: 106)
        pet.onTap = { [weak self] in self?.startCast() }
        v.addSubview(pet)

        castingView.frame = NSRect(x: 55, y: 42, width: 120, height: 62)
        castingView.isHidden = true
        v.addSubview(castingView)

        smallTime.font = .monospacedDigitSystemFont(ofSize: 20, weight: .light)
        smallTime.frame = NSRect(x: 16, y: 156, width: 72, height: 24)
        v.addSubview(smallTime)

        smallLunar.font = .systemFont(ofSize: 9.5)
        smallLunar.textColor = .secondaryLabelColor
        smallLunar.frame = NSRect(x: 16, y: 142, width: 128, height: 12)
        v.addSubview(smallLunar)

        hexView.frame = NSRect(x: 16, y: 58, width: 62, height: 62)
        v.addSubview(hexView)

        titleLabel.font = .systemFont(ofSize: 15, weight: .semibold)
        titleLabel.frame = NSRect(x: 88, y: 115, width: 126, height: 19)
        v.addSubview(titleLabel)

        subLabel.font = .systemFont(ofSize: 10.5)
        subLabel.textColor = .secondaryLabelColor
        subLabel.frame = NSRect(x: 88, y: 100, width: 126, height: 12)
        v.addSubview(subLabel)

        huLabel.font = .systemFont(ofSize: 10.5)
        huLabel.textColor = .secondaryLabelColor
        huLabel.frame = NSRect(x: 88, y: 85, width: 126, height: 12)
        v.addSubview(huLabel)

        bianLabel.font = .systemFont(ofSize: 10.5)
        bianLabel.textColor = .secondaryLabelColor
        bianLabel.frame = NSRect(x: 88, y: 70, width: 126, height: 12)
        v.addSubview(bianLabel)

        tiLabel.font = .systemFont(ofSize: 10.5)
        tiLabel.textColor = .secondaryLabelColor
        tiLabel.frame = NSRect(x: 88, y: 55, width: 126, height: 12)
        v.addSubview(tiLabel)

        searchButton.title = "搜索 ChatGPT"
        searchButton.image = NSImage(systemSymbolName: "magnifyingglass", accessibilityDescription: nil)
        searchButton.imagePosition = .imageLeading
        searchButton.target = self
        searchButton.action = #selector(searchChatGPT)
        searchButton.bezelStyle = .rounded
        searchButton.font = .systemFont(ofSize: 11.5)
        searchButton.frame = NSRect(x: 16, y: 15, width: 198, height: 26)
        v.addSubview(searchButton)

        copyButton.image = NSImage(systemSymbolName: "doc.on.doc", accessibilityDescription: "复制卦象")
        copyButton.title = ""
        copyButton.isBordered = false
        copyButton.contentTintColor = .secondaryLabelColor
        copyButton.target = self
        copyButton.action = #selector(copySentence)
        copyButton.toolTip = "复制成一句话，去任意 AI 里提问"
        copyButton.frame = NSRect(x: 180, y: 17, width: 30, height: 22)
        v.addSubview(copyButton)

        for sub in resultViews { sub.isHidden = true }
        updateClock()
        clockTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            self?.updateClock()
        }
        RunLoop.main.add(clockTimer!, forMode: .common)
    }

    private func updateClock() {
        let now = Date()
        let f = DateFormatter()
        f.dateFormat = "HH:mm"
        let timeStr = f.string(from: now)
        let d = Divination.compute(at: now)
        lunarYearLabel.stringValue = d.lunarYearText
        lunarDateLabel.stringValue = d.lunarDateText
        timeLine.stringValue = "\(d.shichenText) · \(timeStr)"
        smallTime.stringValue = timeStr
        smallLunar.stringValue = "\(d.lunarYearText)\(d.lunarDateText) · \(d.shichenText)"
    }

    @objc private func startCast() {
        guard animTimer == nil else { return }
        let d = Divination.compute(at: Date())
        cast = d
        castDate = Date()
        castingView.lines = d.benLines
        castingView.progress = 0
        castingView.isHidden = false
        pet.isHidden = true
        for sub in resultViews { sub.isHidden = true }
        animStart = Date()
        animTimer = Timer.scheduledTimer(withTimeInterval: 1.0 / 60.0, repeats: true) { [weak self] t in
            guard let self else { return }
            let p = min(1, Date().timeIntervalSince(self.animStart) / 2.4)
            self.castingView.progress = CGFloat(p)
            if p >= 1 {
                t.invalidate()
                self.animTimer = nil
                self.finishCast()
            }
        }
        RunLoop.main.add(animTimer!, forMode: .common)
    }

    private func finishCast() {
        guard let d = cast else { return }
        castingView.isHidden = true
        lunarYearLabel.isHidden = true
        lunarDateLabel.isHidden = true
        timeLine.isHidden = true

        hexView.lines = d.benLines
        hexView.moving = d.movingIndex
        hexView.needsDisplay = true
        titleLabel.stringValue = d.benName
        subLabel.stringValue = "\(d.benUpper.name)上\(d.benLower.name)下 · \(d.movingText)动"
        huLabel.attributedStringValue = Self.tagged("互卦  ", d.huName)
        bianLabel.attributedStringValue = Self.tagged("变卦  ", d.bianName)
        tiLabel.attributedStringValue = Self.tiYong(d.tiName, d.yongName)

        for sub in resultViews {
            sub.alphaValue = 0
            sub.isHidden = false
            NSAnimationContext.runAnimationGroup { ctx in
                ctx.duration = 0.3
                sub.animator().alphaValue = 1
            }
        }
    }

    func resetToIdle() {
        animTimer?.invalidate(); animTimer = nil
        copyResetTimer?.invalidate(); copyResetTimer = nil
        cast = nil
        castDate = nil
        castingView.isHidden = true
        for sub in resultViews { sub.isHidden = true; sub.alphaValue = 1 }
        for sub in idleViews { sub.isHidden = false }
        copyButton.image = NSImage(systemSymbolName: "doc.on.doc", accessibilityDescription: "复制卦象")
    }

    private static func attr(_ s: String, _ color: NSColor, _ weight: NSFont.Weight = .regular) -> NSAttributedString {
        NSAttributedString(string: s, attributes: [
            .font: NSFont.systemFont(ofSize: 10.5, weight: weight),
            .foregroundColor: color,
        ])
    }

    private static func tagged(_ prefix: String, _ name: String) -> NSAttributedString {
        let s = NSMutableAttributedString(attributedString: attr(prefix, .secondaryLabelColor))
        s.append(attr(name, .labelColor, .medium))
        return s
    }

    private static func tiYong(_ ti: String, _ yong: String) -> NSAttributedString {
        let s = NSMutableAttributedString(attributedString: attr("体", .secondaryLabelColor))
        s.append(attr(ti, .labelColor, .medium))
        s.append(attr(" · 用", .secondaryLabelColor))
        s.append(attr(yong, .labelColor, .medium))
        return s
    }

    private var sentence: String {
        guard let d = cast, let cd = castDate else { return "" }
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd HH:mm"
        return "请用梅花易数解读：起卦时间 \(f.string(from: cd))（农历\(d.lunarYearText)\(d.lunarDateText) \(d.shichenText)）。本卦 \(d.benName)（\(d.benUpper.name)上\(d.benLower.name)下），互卦 \(d.huName)，变卦 \(d.bianName)，动爻 \(d.movingText)，体\(d.tiName)用\(d.yongName)。所问："
    }

    @objc private func copySentence() {
        let pb = NSPasteboard.general
        pb.clearContents()
        pb.setString(sentence, forType: .string)
        flashCopied()
    }

    @objc private func searchChatGPT() {
        let pb = NSPasteboard.general
        pb.clearContents()
        pb.setString(sentence, forType: .string)
        flashCopied()
        var comps = URLComponents(string: "https://chatgpt.com/")!
        comps.queryItems = [URLQueryItem(name: "q", value: sentence)]
        if let url = comps.url { NSWorkspace.shared.open(url) }
    }

    private func flashCopied() {
        copyResetTimer?.invalidate()
        let green = NSImage.SymbolConfiguration(paletteColors: [.systemGreen])
        copyButton.image = NSImage(systemSymbolName: "checkmark", accessibilityDescription: "已复制")?
            .withSymbolConfiguration(green)
        copyResetTimer = Timer.scheduledTimer(withTimeInterval: 1.2, repeats: false) { [weak self] _ in
            self?.copyButton.image = NSImage(systemSymbolName: "doc.on.doc", accessibilityDescription: "复制卦象")
        }
    }
}

// MARK: - 状态栏图标（葫芦简笔画）

func makeIcon() -> NSImage {
    let size = NSSize(width: 18, height: 18)
    let img = NSImage(size: size, flipped: false) { rect in
        NSColor.black.setStroke()
        let top = NSBezierPath(ovalIn: NSRect(x: 5.9, y: 8.4, width: 6.2, height: 6.4))
        let body = NSBezierPath(ovalIn: NSRect(x: 4.3, y: 1.6, width: 9.4, height: 9.6))
        top.lineWidth = 1.25
        body.lineWidth = 1.25
        top.stroke()
        body.stroke()
        let stem = NSBezierPath()
        stem.move(to: NSPoint(x: 9, y: 14.8))
        stem.curve(to: NSPoint(x: 10.4, y: 16.6),
                   controlPoint1: NSPoint(x: 9.1, y: 15.6),
                   controlPoint2: NSPoint(x: 9.7, y: 16.4))
        stem.lineWidth = 1.25
        stem.lineCapStyle = .round
        stem.stroke()
        return true
    }
    img.isTemplate = true
    return img
}

// MARK: - App

final class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem!
    var panel: GlassPanel!
    var controller: PopoverController!
    private var globalClick: Any?
    private var escMonitor: Any?
    private let panelSize = NSSize(width: 230, height: 190)

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)

        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        if let button = statusItem.button {
            button.image = makeIcon()
            button.imagePosition = .imageOnly
            button.toolTip = "易历 · 点我问卦"
            button.target = self
            button.action = #selector(togglePanel)
            button.sendAction(on: [.leftMouseUp])
        }

        controller = PopoverController()
        panel = GlassPanel(contentRect: NSRect(origin: .zero, size: panelSize),
                           styleMask: [.borderless, .nonactivatingPanel],
                           backing: .buffered, defer: false)
        panel.contentViewController = controller
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.hasShadow = true
        panel.level = .floating
        panel.isMovable = false
        panel.isMovableByWindowBackground = false
        panel.hidesOnDeactivate = true
        panel.becomesKeyOnlyIfNeeded = false
        panel.isReleasedWhenClosed = false
        panel.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .transient]

        NotificationCenter.default.addObserver(self, selector: #selector(appResigned),
                                               name: NSApplication.didResignActiveNotification, object: nil)

        escMonitor = NSEvent.addLocalMonitorForEvents(matching: .keyDown) { [weak self] e in
            if e.keyCode == 53, let self, self.panel.isVisible {
                self.hidePanel()
                return nil
            }
            return e
        }

        globalClick = NSEvent.addGlobalMonitorForEvents(matching: [.leftMouseDown, .rightMouseDown]) { [weak self] _ in
            guard let self, self.panel.isVisible else { return }
            DispatchQueue.main.async {
                let p = NSEvent.mouseLocation
                // 菜单栏区域交给图标自己的开关逻辑
                if let screen = NSScreen.main, p.y >= screen.visibleFrame.maxY { return }
                if !self.panel.frame.contains(p) { self.hidePanel() }
            }
        }
    }

    @objc private func appResigned() {
        if panel.isVisible { hidePanel() }
    }

    @objc func togglePanel() {
        if panel.isVisible { hidePanel() } else { showPanel() }
    }

    private func showPanel() {
        NSApp.activate(ignoringOtherApps: true)
        if let button = statusItem.button, let win = button.window {
            let rect = win.convertToScreen(button.convert(button.bounds, to: nil))
            var x = rect.midX - panelSize.width / 2
            var y = rect.minY - 6 - panelSize.height
            if let screen = win.screen ?? NSScreen.main {
                let vf = screen.visibleFrame
                x = min(max(x, vf.minX + 8), vf.maxX - panelSize.width - 8)
                y = max(y, vf.minY + 8)
            }
            panel.setFrame(NSRect(x: x, y: y, width: panelSize.width, height: panelSize.height), display: true)
        }
        controller.resetToIdle()
        panel.makeKeyAndOrderFront(nil)
    }

    private func hidePanel() {
        panel.orderOut(nil)
        controller.resetToIdle()
    }
}

// 命令行自检：易历 --print
if CommandLine.arguments.contains("--print") {
    let d = Divination.compute(at: Date())
    print("农历：\(d.lunarYearText)\(d.lunarDateText) \(d.shichenText)")
    print("本卦：\(d.benName)（\(d.benUpper.name)上\(d.benLower.name)下）")
    print("互卦：\(d.huName)（\(d.huUpper.name)上\(d.huLower.name)下）")
    print("变卦：\(d.bianName)（\(d.bianUpper.name)上\(d.bianLower.name)下）")
    print("动爻：\(d.movingText) 体\(d.tiName) 用\(d.yongName)")
    print("链接：\(d.detailURL.absoluteString)")
    exit(0)
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.run()
