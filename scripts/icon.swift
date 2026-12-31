// Draws assets/icon.icns: swift scripts/icon.swift
import AppKit
let side = 1024.0, set = "build/icon.iconset"
let space = CGColorSpace(name: CGColorSpace.sRGB)!
func color(_ r: Double, _ g: Double, _ b: Double, _ a: Double = 1) -> CGColor { CGColor(colorSpace: space, components: [r / 255, g / 255, b / 255, a])! }
let c = CGContext(data: nil, width: 1024, height: 1024, bitsPerComponent: 8, bytesPerRow: 0, space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
c.addPath(CGPath(roundedRect: CGRect(x: 100, y: 100, width: 824, height: 824), cornerWidth: 185, cornerHeight: 185, transform: nil)); c.clip()
c.setFillColor(color(11, 11, 13)); c.fill(CGRect(x: 0, y: 0, width: side, height: side))
c.drawRadialGradient(CGGradient(colorsSpace: space, colors: [color(120, 10, 22, 0.35), color(120, 10, 22, 0)] as CFArray, locations: nil)!, startCenter: CGPoint(x: 512, y: 512), startRadius: 0, endCenter: CGPoint(x: 512, y: 512), endRadius: 400, options: [])
let bars = CGMutablePath(), w = 66.0
for (x, h) in [(-228.0, 130.0), (-126, 260), (126, 260), (228, 130)] { bars.addRoundedRect(in: CGRect(x: 512 + x - w / 2, y: 512 - h / 2, width: w, height: h), cornerWidth: w / 2, cornerHeight: w / 2) }
// The middle bar is a drop: pointed above, round below.
let r = 72.0, low = 372.0, top = 742.0
bars.move(to: CGPoint(x: 512, y: top))
bars.addCurve(to: CGPoint(x: 512 + r, y: low), control1: CGPoint(x: 524, y: 640), control2: CGPoint(x: 512 + r, y: 500))
bars.addArc(center: CGPoint(x: 512, y: low), radius: r, startAngle: 0, endAngle: .pi, clockwise: true)
bars.addCurve(to: CGPoint(x: 512, y: top), control1: CGPoint(x: 512 - r, y: 500), control2: CGPoint(x: 500, y: 640))
c.addPath(bars); c.clip()
c.drawLinearGradient(CGGradient(colorsSpace: space, colors: [color(255, 45, 58), color(163, 13, 28)] as CFArray, locations: nil)!, start: CGPoint(x: 512, y: 742), end: CGPoint(x: 512, y: 300), options: [])
let art = c.makeImage()!
try FileManager.default.createDirectory(atPath: set, withIntermediateDirectories: true)
for size in [16, 32, 128, 256, 512] { for scale in [1, 2] {
    let n = size * scale
    let s = CGContext(data: nil, width: n, height: n, bitsPerComponent: 8, bytesPerRow: 0, space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    s.interpolationQuality = .high; s.draw(art, in: CGRect(x: 0, y: 0, width: n, height: n))
    let png = NSBitmapImageRep(cgImage: s.makeImage()!).representation(using: .png, properties: [:])!
    try png.write(to: URL(fileURLWithPath: "\(set)/icon_\(size)x\(size)\(scale == 2 ? "@2x" : "").png"))
} }
let p = Process(); p.executableURL = URL(fileURLWithPath: "/usr/bin/iconutil"); p.arguments = ["-c", "icns", set, "-o", "assets/icon.icns"]
try p.run(); p.waitUntilExit()
