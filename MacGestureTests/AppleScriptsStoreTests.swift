//
//  AppleScriptsStoreTests.swift
//  MacGestureTests
//

import XCTest
@testable import MacGesture

final class AppleScriptsStoreTests: XCTestCase {
    private var suiteName: String!
    private var defaults: UserDefaults!
    private var store: MGAppleScriptsStore!

    override func setUp() {
        super.setUp()
        suiteName = "MacGestureTests.\(UUID().uuidString)"
        defaults = UserDefaults(suiteName: suiteName)
        defaults.removePersistentDomain(forName: suiteName)
        store = MGAppleScriptsStore(defaults: defaults)
    }

    override func tearDown() {
        defaults.removePersistentDomain(forName: suiteName)
        store = nil
        defaults = nil
        suiteName = nil
        super.tearDown()
    }

    func testAddSaveAndReloadScript() {
        store.addAppleScript("Open Notes", script: "tell application \"Notes\" to activate")
        store.save()

        let reloadedStore = MGAppleScriptsStore(defaults: defaults)
        let id = reloadedStore.id(at: 0)

        XCTAssertEqual(reloadedStore.count, 1)
        XCTAssertFalse(id.isEmpty)
        XCTAssertEqual(reloadedStore.title(at: 0), "Open Notes")
        XCTAssertEqual(reloadedStore.script(id: id), "tell application \"Notes\" to activate")
        XCTAssertEqual(reloadedStore.index(id: id), 0)
    }

    func testSetTitleAndScript() {
        store.addAppleScript("Old", script: "old script")

        store.setTitle(at: 0, title: "New")
        store.setScript(at: 0, script: "new script")

        XCTAssertEqual(store.title(at: 0), "New")
        XCTAssertEqual(store.script(at: 0), "new script")
    }

    func testRemoveAndReInit() {
        store.addAppleScript("One", script: "one")
        store.addAppleScript("Two", script: "two")

        store.remove(at: 0)

        XCTAssertEqual(store.count, 1)
        XCTAssertEqual(store.title(at: 0), "Two")

        store.reInit()

        XCTAssertEqual(store.count, 0)
    }

    func testLoadsExistingArchiveFormat() {
        let legacyScripts = NSMutableArray(array: [
            NSMutableDictionary(dictionary: [
                "title": "Legacy",
                "script": "legacy script",
                "id": "legacy-id"
            ])
        ])
        defaults.set(NSKeyedArchiver.archivedData(withRootObject: legacyScripts), forKey: "appleScripts")

        let reloadedStore = MGAppleScriptsStore(defaults: defaults)

        XCTAssertEqual(reloadedStore.count, 1)
        XCTAssertEqual(reloadedStore.title(at: 0), "Legacy")
        XCTAssertEqual(reloadedStore.script(id: "legacy-id"), "legacy script")
    }
}
