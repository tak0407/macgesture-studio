//
//  MGAppleScriptsStore.swift
//  MacGesture
//

import Foundation

@objc(MGAppleScriptsStore)
final class MGAppleScriptsStore: NSObject {
    private let defaults: UserDefaults
    private let scriptsKey = "appleScripts"

    @objc dynamic var appleScriptsList: NSMutableArray

    @objc override convenience init() {
        self.init(defaults: .standard)
    }

    init(defaults: UserDefaults) {
        self.defaults = defaults
        if let data = defaults.object(forKey: scriptsKey) as? Data,
           let scripts = NSKeyedUnarchiver.unarchiveObject(with: data) as? [Any] {
            self.appleScriptsList = NSMutableArray(array: scripts)
        } else {
            self.appleScriptsList = NSMutableArray()
        }
        super.init()
    }

    @objc func reInit() {
        appleScriptsList.removeAllObjects()
    }

    @objc var nsData: Data {
        NSKeyedArchiver.archivedData(withRootObject: appleScriptsList)
    }

    @objc func save() {
        defaults.set(nsData, forKey: scriptsKey)
        defaults.synchronize()
    }

    @objc var count: Int {
        appleScriptsList.count
    }

    @objc(titleAtIndex:)
    func title(at index: Int) -> String {
        scriptDictionary(at: index)?["title"] as? String ?? ""
    }

    @objc(scriptAtIndex:)
    func script(at index: Int) -> String {
        scriptDictionary(at: index)?["script"] as? String ?? ""
    }

    @objc(idAtIndex:)
    func id(at index: Int) -> String {
        scriptDictionary(at: index)?["id"] as? String ?? ""
    }

    @objc(getScriptById:)
    func script(id: String) -> String {
        scriptDictionary(id: id)?["script"] as? String ?? ""
    }

    @objc(getIndexById:)
    func index(id: String) -> Int {
        for (index, item) in appleScriptsList.enumerated() {
            guard let dict = item as? NSDictionary, dict["id"] as? String == id else {
                continue
            }
            return index
        }
        return -1
    }

    @objc(setScriptAtIndex:script:)
    func setScript(at index: Int, script: String) {
        scriptDictionary(at: index)?["script"] = script
    }

    @objc(setTitleAtIndex:title:)
    func setTitle(at index: Int, title: String) {
        scriptDictionary(at: index)?["title"] = title
    }

    @objc(addAppleScript:script:)
    func addAppleScript(_ title: String, script: String) {
        let item = NSMutableDictionary()
        item["title"] = title
        item["script"] = script
        item["id"] = ProcessInfo.processInfo.globallyUniqueString
        appleScriptsList.add(item)
    }

    @objc(removeAtIndex:)
    func remove(at index: Int) {
        appleScriptsList.removeObject(at: index)
    }

    private func scriptDictionary(at index: Int) -> NSMutableDictionary? {
        guard index >= 0, index < appleScriptsList.count else {
            return nil
        }
        return appleScriptsList[index] as? NSMutableDictionary
    }

    private func scriptDictionary(id: String) -> NSMutableDictionary? {
        for item in appleScriptsList {
            guard let dict = item as? NSMutableDictionary, dict["id"] as? String == id else {
                continue
            }
            return dict
        }
        return nil
    }
}
