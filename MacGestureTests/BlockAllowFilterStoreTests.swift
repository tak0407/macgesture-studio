//
//  BlockAllowFilterStoreTests.swift
//  MacGestureTests
//

import XCTest
@testable import MacGesture

final class BlockAllowFilterStoreTests: XCTestCase {
    private var suiteName: String!
    private var defaults: UserDefaults!
    private var store: MGBlockAllowFilterStore!

    override func setUp() {
        super.setUp()
        suiteName = "MacGestureTests.\(UUID().uuidString)"
        defaults = UserDefaults(suiteName: suiteName)
        defaults.removePersistentDomain(forName: suiteName)
        store = MGBlockAllowFilterStore(defaults: defaults)
    }

    override func tearDown() {
        defaults.removePersistentDomain(forName: suiteName)
        store = nil
        defaults = nil
        suiteName = nil
        super.tearDown()
    }

    func testListTextTrimsBlankLines() {
        store.blockListText = " *safari \n\n\t*chrome\n"

        XCTAssertEqual(store.blockList, ["*safari", "*chrome"])
        XCTAssertEqual(store.blockListText, "*safari\n*chrome")
    }

    func testBlockModeSkipsBlockedBundle() {
        store.isInAllowListMode = false
        store.blockList = ["*safari"]

        XCTAssertFalse(store.shouldHookMouseEvent(forApp: "com.apple.Safari"))
        XCTAssertTrue(store.shouldHookMouseEvent(forApp: "com.apple.finder"))
    }

    func testAllowModeOnlyHooksAllowedBundle() {
        store.isInAllowListMode = true
        store.allowList = ["*safari"]

        XCTAssertTrue(store.shouldHookMouseEvent(forApp: "com.apple.Safari"))
        XCTAssertFalse(store.shouldHookMouseEvent(forApp: "com.apple.finder"))
    }

    func testLegacyBlockFilterMigration() {
        defaults.set("*safari|*chrome", forKey: "blockFilter")

        store.compatibleProcedureWithPreviousVersionBlockRules()

        XCTAssertFalse(store.isInAllowListMode)
        XCTAssertEqual(store.blockList, ["*safari", "*chrome"])
        XCTAssertNil(defaults.string(forKey: "blockFilter"))
    }
}
