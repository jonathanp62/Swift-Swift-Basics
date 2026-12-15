//
//  Int+Extensions.swift
//  Learning
//
//  Created by Jonathan Parker on 12/2/26.
//

import Foundation

extension Int: SimpleProtocol {
    var simpleDescription: String {
        return "The number \(self)"
    }
    
    /// The function that mutates the integer value
    mutating func adjust() {
        self += 42
    }
 }
