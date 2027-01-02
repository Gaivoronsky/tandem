// Makes the icons of the app out of the pictures in this folder. macOS only, with nothing to install:
//
//   swift scripts/logo/make-icons.swift
//
// The mark is engraved, and the smaller an icon is, the fewer lines it has: large.svg from 512 px, medium.svg with 128 and
// 256 px, and small.svg up to 64 px, without lines and on a grid of 14. medium-for-light.svg is the one for light grounds.
import AppKit
import SwiftUI

let folder = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
let root = folder.deletingLastPathComponent().deletingLastPathComponent()
let icons = root.appendingPathComponent("frontend/src-tauri/icons")
let pages = root.appendingPathComponent("frontend/public")

/// A mark is one shape of straight lines. It is read from its file and drawn as such, because NSImage makes the lines soft.
struct Mark {
  let shape = CGMutablePath()
  let box: [Double]

  init(_ name: String) {
    let text = try! String(contentsOf: folder.appendingPathComponent(name), encoding: .utf8)
    box = text.firstMatch(of: #/viewBox="([^"]+)"/#)!.1.split(separator: " ").map { Double($0)! }
    for step in text.firstMatch(of: #/ d="([MLZ\d. -]+)"/#)!.1.matches(of: #/([MLZ])(?:([\d.-]+) ([\d.-]+))?/#) {
      guard let x = step.2.flatMap({ Double($0) }), let y = step.3.flatMap({ Double($0) }) else { shape.closeSubpath(); continue }
      step.1 == "M" ? shape.move(to: CGPoint(x: x, y: y)) : shape.addLine(to: CGPoint(x: x, y: y))
    }
  }

  func draw(_ context: CGContext, in frame: CGRect, color: CGColor = copper) {
    context.saveGState()
    // In the file y goes down
    context.translateBy(x: frame.minX, y: frame.maxY)
    context.scaleBy(x: frame.width / box[2], y: -frame.height / box[3])
    context.translateBy(x: -box[0], y: -box[1])
    context.addPath(shape)
    context.setFillColor(color)
    context.fillPath(using: .evenOdd)
    context.restoreGState()
  }
}

let copper = CGColor(srgbRed: 0xE8 / 255, green: 0x93 / 255, blue: 0x5A / 255, alpha: 1)
/// The ground of the icon
let ground = CGColor(srgbRed: 0x14 / 255, green: 0x10 / 255, blue: 0x0E / 255, alpha: 1)
let (large, medium, small) = (Mark("large.svg"), Mark("medium.svg"), Mark("small.svg"))

/// RGBA with 8 bits: Tauri takes nothing else.
func draw(_ side: Int, _ paint: (CGContext) -> Void) -> CGImage {
  let context = CGContext(
    data: nil, width: side, height: side, bitsPerComponent: 8, bytesPerRow: side * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!,
    bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
  paint(context)
  return context.makeImage()!
}

/// The icon in a tile with round corners. `margin` is empty on each side, `radius` a part of the side of the tile.
func tile(_ side: Int, margin: CGFloat, radius: CGFloat, hasShadow: Bool) -> CGImage {
  draw(side) { context in
    let size = CGFloat(side)
    let frame = CGRect(x: 0, y: 0, width: size, height: size).insetBy(dx: margin, dy: margin)
    let shape = RoundedRectangle(cornerRadius: frame.width * radius, style: .continuous).path(in: frame).cgPath
    if hasShadow {
      context.saveGState()
      context.setShadow(offset: CGSize(width: 0, height: -size * 0.01), blur: size * 0.02, color: NSColor.black.withAlphaComponent(0.3).cgColor)
      context.addPath(shape)
      context.setFillColor(.black)
      context.fillPath()
      context.restoreGState()
    }
    context.addPath(shape)
    context.clip()
    context.setFillColor(ground)
    context.fill(frame)
    // The mark takes 79% of the tile. The engraved pictures have a margin of their own.
    if side > 64 {
      let inside = frame.width * 0.8187
      return (side > 256 ? large : medium).draw(context, in: frame.insetBy(dx: (frame.width - inside) / 2, dy: (frame.width - inside) / 2))
    }
    // The bars of the small one are 2 steps of its grid wide, and have whole pixels
    let step = (frame.width * 0.88 / 14 * 2).rounded(.down) / 2
    let edge = ((size - step * 14) / 2).rounded(.down)
    small.draw(context, in: CGRect(x: edge, y: size - edge - step * 14, width: step * 14, height: step * 14))
  }
}

/// The usual form of icons on macOS: 824 of 1024 pixels, and transparent around it. With 16 pixels there is no room for that.
/// https://developer.apple.com/design/human-interface-guidelines/app-icons
func macIcon(_ side: Int) -> CGImage {
  let margin = side > 16 ? (CGFloat(side) * 100 / 1024).rounded(.down) : 0
  return tile(side, margin: margin, radius: 185.4 / 824, hasShadow: side > 32)
}

/// For Windows and Linux, up to the edge
func fullIcon(_ side: Int) -> CGImage { tile(side, margin: 0, radius: 0.18, hasShadow: false) }

func png(_ picture: CGImage) -> Data { NSBitmapImageRep(cgImage: picture).representation(using: .png, properties: [:])! }

func write(_ picture: CGImage, _ name: String, in place: URL = icons) throws { try png(picture).write(to: place.appendingPathComponent(name)) }

/// Windows reads only the one with 256 pixels as PNG everywhere, the others as a bitmap: rows from the bottom, blue first,
/// then a mask of one bit that nobody needs any more. https://learn.microsoft.com/windows/win32/menurc/about-icons
func ico(_ sides: [Int]) -> Data {
  func bytes(_ numbers: [Int], _ size: Int) -> Data { Data(numbers.flatMap { number in (0..<size).map { UInt8(number >> ($0 * 8) & 255) } }) }
  let pictures = sides.map { side -> Data in
    let picture = fullIcon(side)
    if side == 256 { return png(picture) }
    let plain = NSBitmapImageRep(cgImage: picture)
    var data = bytes([40, side, side * 2], 4) + bytes([1, 32], 2) + bytes([0, 0, 0, 0, 0, 0], 4)
    for y in (0..<side).reversed() {
      for x in 0..<side {
        let color = plain.colorAt(x: x, y: y)!
        data += bytes([color.blueComponent, color.greenComponent, color.redComponent, color.alphaComponent].map { Int(($0 * 255).rounded()) }, 1)
      }
    }
    return data + Data(count: (side + 31) / 32 * 4 * side)
  }
  var start = 6 + 16 * sides.count
  var head = bytes([0, 1, sides.count], 2)
  for (side, data) in zip(sides, pictures) {
    head += bytes([side & 255, side & 255, 0, 0], 1) + bytes([1, 32], 2) + bytes([data.count, start], 4)
    start += data.count
  }
  return pictures.reduce(head, +)
}

// The app on macOS
let set = FileManager.default.temporaryDirectory.appendingPathComponent("\(UUID().uuidString).iconset")
try FileManager.default.createDirectory(at: set, withIntermediateDirectories: true)
for side in [16, 32, 128, 256, 512] {
  try write(macIcon(side), "icon_\(side)x\(side).png", in: set)
  try write(macIcon(side * 2), "icon_\(side)x\(side)@2x.png", in: set)
}
let icns = icons.appendingPathComponent("app_icon.icns")
let iconutil = try Process.run(URL(fileURLWithPath: "/usr/bin/iconutil"), arguments: ["-c", "icns", set.path, "-o", icns.path])
iconutil.waitUntilExit()
guard iconutil.terminationStatus == 0 else { exit(1) }
try FileManager.default.removeItem(at: set)

// Windows and Linux
for side in [16, 32, 128, 256, 512] { try write(fullIcon(side), side == 32 || side == 128 ? "\(side)x\(side).png" : "icon_\(side)x\(side).png") }
try write(fullIcon(1024), "icon.png")
try ico([16, 24, 32, 48, 64, 256]).write(to: icons.appendingPathComponent("app_icon.ico"))

// The icon in the menu bar: 18 points high, and the mark with 14 of them. Only its shape counts, macOS gives it its color.
try write(draw(36) { small.draw($0, in: CGRect(x: 4, y: 4, width: 28, height: 28), color: .black) }, "menu_bar.png")

// The interface
for (name, page) in [("medium.svg", "logo-dark.svg"), ("medium-for-light.svg", "logo-light.svg")] {
  try Data(contentsOf: folder.appendingPathComponent(name)).write(to: pages.appendingPathComponent(page))
}
try ico([16, 32, 48]).write(to: root.appendingPathComponent("frontend/src/app/favicon.ico"))
