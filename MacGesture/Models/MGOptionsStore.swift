//
//  MGOptionsStore.swift
//  MacGesture
//

import AppKit

@objc(MGOptionsStore)
final class MGOptionsStore: NSObject {
    private let defaults: UserDefaults

    @objc override convenience init() {
        self.init(defaults: .standard)
    }

    init(defaults: UserDefaults) {
        self.defaults = defaults
        super.init()
    }

    @objc func setLineColor(_ color: NSColor?) {
        setColor(color, forKey: "lineColor")
    }

    @objc func lineColor() -> NSColor {
        color(forKey: "lineColor", defaultColor: Self.defaultColor)
    }

    @objc func setPreviewColor(_ color: NSColor?) {
        setColor(color, forKey: "previewColor")
    }

    @objc func previewColor() -> NSColor {
        color(forKey: "previewColor", defaultColor: Self.defaultColor)
    }

    @objc func setPreviewBgColor(_ color: NSColor?) {
        setColor(color, forKey: "previewBgColor")
    }

    @objc func previewBgColor() -> NSColor {
        color(forKey: "previewBgColor", defaultColor: Self.defaultBgColor)
    }

    @objc func setNoteColor(_ color: NSColor?) {
        setColor(color, forKey: "noteColor")
    }

    @objc func noteColor() -> NSColor {
        color(forKey: "noteColor", defaultColor: Self.defaultColor)
    }

    @objc func setNoteBgColor(_ color: NSColor?) {
        setColor(color, forKey: "noteBgColor")
    }

    @objc func noteBgColor() -> NSColor {
        color(forKey: "noteBgColor", defaultColor: Self.defaultBgColor)
    }

    @objc func setPreviewPosition(_ position: Int) {
        defaults.set(position, forKey: "previewPosition")
    }

    @objc func previewPosition() -> Int {
        defaults.integer(forKey: "previewPosition")
    }

    private func setColor(_ color: NSColor?, forKey key: String) {
        guard let color = color else {
            defaults.removeObject(forKey: key)
            return
        }

        let colorData = NSKeyedArchiver.archivedData(withRootObject: color)
        defaults.set(colorData, forKey: key)
    }

    private func color(forKey key: String, defaultColor: NSColor) -> NSColor {
        guard let colorData = defaults.object(forKey: key) as? Data else {
            return defaultColor
        }

        return NSKeyedUnarchiver.unarchiveObject(with: colorData) as? NSColor ?? defaultColor
    }

    private static var defaultColor: NSColor {
        NSColor.textColor
    }

    private static var defaultBgColor: NSColor {
        NSColor.textColor.withAlphaComponent(0.1)
    }
}
