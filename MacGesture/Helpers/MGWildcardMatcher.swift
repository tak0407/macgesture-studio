//
//  MGWildcardMatcher.swift
//  MacGesture
//

import Foundation

@objc(MGWildcardMatcher)
final class MGWildcardMatcher: NSObject {
    @objc(matchesValue:filters:ignoreCase:)
    class func matches(value: String, filters: [String], ignoreCase: Bool) -> Bool {
        let candidate = ignoreCase ? value.lowercased() : value
        var result = false

        for filter in filters {
            var wildcard = ignoreCase ? filter.lowercased() : filter
            let negated = wildcard.hasPrefix("!")
            if negated {
                wildcard.removeFirst()
            }

            let predicate = NSPredicate(format: "self LIKE %@", wildcard)
            let matched = predicate.evaluate(with: candidate)

            if matched && !negated {
                result = true
            } else if matched && negated {
                result = false
            }
        }

        return result
    }

    @objc(matchesValue:filterExpression:ignoreCase:)
    class func matches(value: String, filterExpression: String, ignoreCase: Bool) -> Bool {
        let separators = CharacterSet(charactersIn: "|\n")
        let filters = filterExpression.components(separatedBy: separators)
        return matches(value: value, filters: filters, ignoreCase: ignoreCase)
    }
}
