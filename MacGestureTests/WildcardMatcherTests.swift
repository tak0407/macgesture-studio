//
//  WildcardMatcherTests.swift
//  MacGestureTests
//

import XCTest
@testable import MacGesture

final class WildcardMatcherTests: XCTestCase {
    func testWildcardExpressionMatchesIgnoringCase() {
        XCTAssertTrue(
            MGWildcardMatcher.matches(
                value: "com.apple.Safari",
                filterExpression: "*safari",
                ignoreCase: true
            )
        )
    }

    func testLaterNegatedRuleOverridesEarlierMatch() {
        XCTAssertFalse(
            MGWildcardMatcher.matches(
                value: "com.apple.Safari",
                filterExpression: "*|!*safari",
                ignoreCase: true
            )
        )
    }

    func testLaterPositiveRuleCanOverrideEarlierNegation() {
        XCTAssertTrue(
            MGWildcardMatcher.matches(
                value: "com.apple.Safari",
                filterExpression: "!*safari|*",
                ignoreCase: true
            )
        )
    }
}
