//
//  OptionsStoreTests.swift
//  MacGestureTests
//

import AppKit
import XCTest
@testable import MacGesture

final class OptionsStoreTests: XCTestCase {
    private var suiteName: String!
    private var defaults: UserDefaults!
    private var store: MGOptionsStore!

    override func setUp() {
        super.setUp()
        suiteName = "MacGestureTests.\(UUID().uuidString)"
        defaults = UserDefaults(suiteName: suiteName)
        defaults.removePersistentDomain(forName: suiteName)
        store = MGOptionsStore(defaults: defaults)
    }

    override func tearDown() {
        defaults.removePersistentDomain(forName: suiteName)
        store = nil
        defaults = nil
        suiteName = nil
        super.tearDown()
    }

    func testColorRoundTripUsesExistingArchiveFormat() {
        let color = NSColor(calibratedRed: 0.25, green: 0.5, blue: 0.75, alpha: 0.9)

        store.setLineColor(color)

        let storedData = defaults.data(forKey: "lineColor")
        XCTAssertNotNil(storedData)
        XCTAssertNotNil(store.lineColor())
        XCTAssertEqual(store.lineColor().alphaComponent, 0.9, accuracy: 0.001)
    }

    func testNilColorClearsStoredValue() {
        store.setPreviewColor(NSColor.red)
        store.setPreviewColor(nil)

        XCTAssertNil(defaults.object(forKey: "previewColor"))
    }

    func testPreviewPositionRoundTrip() {
        store.setPreviewPosition(36)

        XCTAssertEqual(store.previewPosition(), 36)
    }
}
