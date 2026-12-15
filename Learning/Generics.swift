//
//  Generics.swift
//  Swift-Basics
//
//  Created by Jonathan Parker on 12/13/26.
//

import Foundation

/// The generics module
enum Generics {
    /// The run functions
    static func run() {
        print(makeArray(repeating: "knock", numberOfTimes: 4))
        print(makeArray(repeating: 64, numberOfTimes: 4))
        print(anyCommonElements([1, 2, 3], [3]))    // True
        
        print(commonElements(
            ["one", "two", "three", "four", "five"],
            ["two", "three", "four", "five", "six"]
        ))
    }
    
    /// Make an array of elements
    /// - Parameters:
    ///   - element: The element of type T
    ///   - numberOfTimes: The number of elements to create
    /// - Returns: The array of elements
    private static func makeArray<T> (repeating element: T, numberOfTimes: Int) -> [T] {
        var result: [T] = []
        
        for _ in 0..<numberOfTimes {
            result.append(element)
        }
        
        return result
    }
    
    /// Return true if a sequence (Array, Set, Range) contains any elements
    /// in comon with another sequence. The two sequence must be of the
    /// same type (T.Element == U.Element) and Equatable (implements ==).
    /// - Parameters:
    ///   - lhs: The left hand sequence
    ///   - rhs: The right hand sequence
    /// - Returns: True if the left hand sequence contains any of the elements in the right hand sequence
    private static func anyCommonElements<T: Sequence, U: Sequence>(_ lhs: T, _ rhs: U) -> Bool
        where T.Element: Equatable, T.Element == U.Element {
            for lhsItem in lhs {
                for rhsItem in rhs {
                    if lhsItem == rhsItem {
                        return true
                    }
                }
            }
            
            return false
    }
    
    /// Return an array of elements that exist in both sequences.
    /// - Parameters:
    ///   - lhs: The left hand sequence
    ///   - rhs: The right hand sequence
    /// - Returns: The array of elements that exist in both sequences
    private static func commonElements<T: Sequence, U: Sequence>(_ lhs: T, _ rhs: U) -> [T.Element]
        where T.Element: Equatable, T.Element == U.Element {
            var commons: [T.Element] = []
            
            for lhsItem in lhs {
                for rhsItem in rhs {
                    if lhsItem == rhsItem {
                        commons.append(lhsItem)
                    }
                }
            }

            return commons
    }
}
