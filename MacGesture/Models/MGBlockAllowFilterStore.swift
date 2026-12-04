//
//  MGBlockAllowFilterStore.swift
//  MacGesture
//

import Foundation

@objc(MGBlockAllowFilterStore)
final class MGBlockAllowFilterStore: NSObject {
    private enum Key {
        static let blockList = "filterBlackList"
        static let allowList = "filterWhiteList"
        static let isInAllowMode = "filterIsInWhiteMode"
        static let legacyBlockFilter = "blockFilter"
    }

    private let defaults: UserDefaults

    @objc override convenience init() {
        self.init(defaults: .standard)
    }

    init(defaults: UserDefaults) {
        self.defaults = defaults
        super.init()
    }

    @objc var isInAllowListMode: Bool {
        get {
            defaults.bool(forKey: Key.isInAllowMode)
        }
        set {
            defaults.set(newValue, forKey: Key.isInAllowMode)
            defaults.synchronize()
        }
    }

    @objc var blockList: [String] {
        get {
            defaults.stringArray(forKey: Key.blockList) ?? []
        }
        set {
            defaults.set(newValue, forKey: Key.blockList)
            defaults.synchronize()
        }
    }

    @objc var allowList: [String] {
        get {
            defaults.stringArray(forKey: Key.allowList) ?? []
        }
        set {
            defaults.set(newValue, forKey: Key.allowList)
            defaults.synchronize()
        }
    }

    @objc var blockListText: String {
        get {
            blockList.joined(separator: "\n")
        }
        set {
            blockList = Self.rules(from: newValue)
        }
    }

    @objc var allowListText: String {
        get {
            allowList.joined(separator: "\n")
        }
        set {
            allowList = Self.rules(from: newValue)
        }
    }

    @objc(shouldHookMouseEventForApp:)
    func shouldHookMouseEvent(forApp bundleName: String) -> Bool {
        if isInAllowListMode {
            return matches(bundleName: bundleName, rules: allowList)
        }

        return !matches(bundleName: bundleName, rules: blockList)
    }

    @objc func compatibleProcedureWithPreviousVersionBlockRules() {
        guard let legacyFilter = defaults.string(forKey: Key.legacyBlockFilter) else {
            return
        }

        isInAllowListMode = false
        blockListText = legacyFilter.replacingOccurrences(of: "|", with: "\n")
        defaults.removeObject(forKey: Key.legacyBlockFilter)
        defaults.synchronize()
    }

    private func matches(bundleName: String, rules: [String]) -> Bool {
        let candidate = bundleName.lowercased()

        for filter in rules {
            let predicate = NSPredicate(format: "self LIKE %@", filter.lowercased())
            if predicate.evaluate(with: candidate) {
                return true
            }
        }

        return false
    }

    private static func rules(from text: String) -> [String] {
        text.components(separatedBy: "\n")
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
    }
}
