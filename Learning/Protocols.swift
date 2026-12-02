//
//  Protocols.swift
//  Learning
//
//  Created by Jonathan Parker on 12/2/26.
//

import Foundation

/// The protocols module
enum Protocols {
    /// The run function
    static func run() {
        simpleClass()
        simpleStruct()
        simpleEnum()
    }
    
    /// The simple class
    private static func simpleClass() {
        let mySimpleClass = SimpleClass()
        
        mySimpleClass.adjust()
        
        print(mySimpleClass.simpleDescription)
    }
    
    /// The simple structur
    private static func simpleStruct() {
        var mySimpleStruct = SimpleStruct()
        
        mySimpleStruct.adjust()
        
        print(mySimpleStruct.simpleDescription)
    }
    
    private static func simpleEnum() {
        var order = SimpleEnumeration.pending
        
        print(order.simpleDescription)  // Processed
        order.adjust()
        print(order.simpleDescription)  // Shipped
        order.adjust()
        print(order.simpleDescription)  // Delivered
    }
}
