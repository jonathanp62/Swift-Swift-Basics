//
//  Concurrency.swift
//  Learning
//
//  Created by Jonathan Parker on 11/30/26.
//

import Foundation

/// The concurrency module
enum Concurrency {    
    /// An asynchronous function
    /// - Parameter server: The type of server
    /// - Returns: A numeric user ID
    private static func fetchUserID(from server: String) async -> Int {
        if server == "primary" {
            return 97
        }
        
        return 501
    }
    
    /// An asynchronous function
    /// - Parameter server: The type of server
    /// - Returns: The name of the user
    private static func fetchUsername(from server: String) async -> String {
        let userID = await fetchUserID(from: server)
        
        if userID == 501 {
            return "John Appleseed"
        }
        
        return "Guest"
    }
    
    /// An asynchronous function
    /// - Parameter server: The type of server
    static func connectUser(to server: String) async {
        async let userID = fetchUserID(from: server)
        async let username = fetchUsername(from: server)
        
        let greeting = await "Hello \(username), user ID \(userID)"
        
        print(greeting)
    }
}
