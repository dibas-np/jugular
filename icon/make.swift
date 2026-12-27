import AppKit
import SwiftUI

guard CommandLine.arguments.count == 2 else { fatalError("usage: swift make.swift FOLDER") }
let out = URL(fileURLWithPath: CommandLine.arguments[1])

func color(_ hex: Int, _ alpha: Double = 1) -> CGColor {
    CGColor(srgbRed: Double(hex >> 16 & 255) / 255, green: Double(hex >> 8 & 255) / 255, blue: Double(hex & 255) / 255, alpha: alpha)
}

func card(_ x: Double, _ y: Double, _ w: Double, _ h: Double, _ radius: Double) -> CGPath {
    RoundedRectangle(cornerRadius: radius, style: .continuous).path(in: CGRect(x: x, y: y, width: w, height: h)).cgPath
}

func drop(_ x: Double, _ y: Double, _ scale: Double) -> CGPath {
    let p = CGMutablePath()
    let t = CGAffineTransform(translationX: x, y: y).scaledBy(x: scale, y: scale)
    p.move(to: CGPoint(x: 0, y: -290), transform: t)
    p.addCurve(to: CGPoint(x: 200, y: 90), control1: CGPoint(x: 70, y: -170), control2: CGPoint(x: 200, y: -40), transform: t)
    p.addArc(center: CGPoint(x: 0, y: 90), radius: 200, startAngle: 0, endAngle: .pi, clockwise: false, transform: t)
    p.addCurve(to: CGPoint(x: 0, y: -290), control1: CGPoint(x: -200, y: -40), control2: CGPoint(x: -70, y: -170), transform: t)
    p.closeSubpath()
    return p
}

extension CGContext {
    /// `px` is pixels per unit, because shadows ignore the scale.
    func paint(_ path: CGPath, _ top: Int, _ bottom: Int, px: Double, shadow: Double, edge: Double) {
        let box = path.boundingBox
        saveGState()
        setShadow(offset: CGSize(width: 0, height: -12 * px), blur: 30 * px, color: color(0x000000, shadow))
        addPath(path); setFillColor(color(bottom)); fillPath()
        restoreGState()
        saveGState()
        addPath(path); clip()
        let fill = CGGradient(colorsSpace: nil, colors: [color(top), color(bottom)] as CFArray, locations: nil)!
        drawLinearGradient(fill, start: CGPoint(x: 0, y: box.minY), end: CGPoint(x: 0, y: box.maxY), options: [])
        addPath(path); setLineWidth(8); replacePathWithStrokedPath(); clip()
        let light = CGGradient(colorsSpace: nil, colors: [color(0xffffff, edge), color(0xffffff, 0)] as CFArray, locations: nil)!
        drawLinearGradient(light, start: CGPoint(x: 0, y: box.minY), end: CGPoint(x: 0, y: box.midY), options: [])
        restoreGState()
    }
}

func icon(_ size: Int) -> Data {
    let c = CGContext(data: nil, width: size, height: size, bitsPerComponent: 8, bytesPerRow: 0,
                      space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    let px = Double(size) / 1024
    c.translateBy(x: 0, y: Double(size)); c.scaleBy(x: px, y: -px)
    c.paint(card(100, 100, 824, 824, 186), 0x3d3f4a, 0x121318, px: px, shadow: 0.35, edge: 0.28)
    if size <= 64 {
        c.paint(card(270, 230, 484, 260, 70), 0xb4b7c4, 0x8e91a0, px: px, shadow: 0, edge: 0)
        c.paint(card(180, 345, 664, 470, 96), 0xff5257, 0xc90d28, px: px, shadow: 0.4, edge: 0)
        c.paint(drop(512, 572, 0.66), 0xffffff, 0xffe9e4, px: px, shadow: 0, edge: 0)
    } else {
        c.paint(card(330, 232, 364, 200, 48), 0x6a6d7a, 0x565965, px: px, shadow: 0.3, edge: 0.3)
        c.paint(card(268, 302, 488, 240, 56), 0xb0b3c1, 0x868998, px: px, shadow: 0.35, edge: 0.45)
        c.paint(card(200, 384, 624, 420, 72), 0xff5257, 0xbf0a24, px: px, shadow: 0.45, edge: 0.5)
        c.setFillColor(color(0xffffff, 0.75))
        for x in [262.0, 312, 362] { c.fillEllipse(in: CGRect(x: x - 16, y: 430, width: 32, height: 32)) }
        c.paint(drop(512, 600, 0.55), 0xffffff, 0xffe3dd, px: px, shadow: 0.22, edge: 0)
    }
    return NSBitmapImageRep(cgImage: c.makeImage()!).representation(using: .png, properties: [:])!
}

let set = FileManager.default.temporaryDirectory.appendingPathComponent("\(UUID().uuidString).iconset")
try FileManager.default.createDirectory(at: set, withIntermediateDirectories: true)
for points in [16, 32, 128, 256, 512] {
    try icon(points).write(to: set.appendingPathComponent("icon_\(points)x\(points).png"))
    try icon(points * 2).write(to: set.appendingPathComponent("icon_\(points)x\(points)@2x.png"))
}
let pack = try Process.run(URL(fileURLWithPath: "/usr/bin/iconutil"),
                           arguments: ["-c", "icns", set.path, "-o", out.appendingPathComponent("Jugular.icns").path])
pack.waitUntilExit()
try FileManager.default.removeItem(at: set)
guard pack.terminationStatus == 0 else { fatalError("iconutil failed") }

var page = CGRect(x: 0, y: 0, width: 18, height: 18)
let pdf = CGContext(out.appendingPathComponent("menubar.pdf") as CFURL, mediaBox: &page, nil)!
pdf.beginPDFPage(nil)
pdf.translateBy(x: 0, y: 18); pdf.scaleBy(x: 1, y: -1)
pdf.addPath(card(3, 2.5, 12, 1, 0.5)); pdf.fillPath()
pdf.addPath(card(1, 4.5, 16, 11, 2)); pdf.addPath(drop(9, 10, 0.0135)); pdf.fillPath(using: .evenOdd)
pdf.endPDFPage()
pdf.closePDF()

// Finder writes the names in black.
let back = CGContext(data: nil, width: 1080, height: 720, bitsPerComponent: 8, bytesPerRow: 0,
                     space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
back.translateBy(x: 0, y: 720); back.scaleBy(x: 2, y: -2)
let paper = CGGradient(colorsSpace: nil, colors: [color(0xfbfafb), color(0xe9e7ea)] as CFArray, locations: nil)!
back.drawLinearGradient(paper, start: .zero, end: CGPoint(x: 0, y: 360), options: [])
back.setStrokeColor(color(0xd9182f)); back.setLineWidth(4); back.setLineCap(.round); back.setLineJoin(.round)
back.addLines(between: [CGPoint(x: 243, y: 160), CGPoint(x: 295, y: 160)])
back.addLines(between: [CGPoint(x: 281, y: 146), CGPoint(x: 295, y: 160), CGPoint(x: 281, y: 174)])
back.strokePath()
let shot = NSBitmapImageRep(cgImage: back.makeImage()!)
shot.size = NSSize(width: 540, height: 360)
try shot.representation(using: .png, properties: [:])!.write(to: out.appendingPathComponent("dmg.png"))
