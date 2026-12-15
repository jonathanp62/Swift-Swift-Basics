//
//  Application.swift
//  Learning
//
//  Created by Jonathan Parker on 11/26/26.
//

import Foundation

/// The application module
@main
enum Application {
    /// The main function
    static func main() {
        print(hello(person: nil))
        print("Hello, World!")
        print(hello(person: "Jonathan"))
        
        Variables.run()
        Arrays.run()
        Dictionaries.run()
        ControlFlow.run()
        Functions.run()
        Closures.run()
        Classes.run()
        Enumerations.run()
        Protocols.run()
        ErrorHandling.run()
        Generics.run()

        concurrency()
        intExtension()
    }
    
    /// The hello function
    /// - Parameter person: The optional name of the person
    /// - Returns: A personalized greeting string
    private static func hello(person: String?) -> String {
        guard let person else {
            return "Hello!"
        }
        
        return "Hello, \(person)!"
    }
    
    /// The concurrency function
    private static func concurrency() {
        let dispatchGroup = DispatchGroup()
        let servers = ["primary", "secondary"]

        dispatchGroup.enter()
        
        Task.detached {
            await withTaskGroup(of: Void.self) { taskGroup in
                for server in servers {
                    taskGroup.addTask {
                        await Concurrency.connectUser(to: server)
                    }
                }
            }
            
            let serverConnection = ServerConnection()
            let userID = await serverConnection.connect()
            
            print("User ID: \(userID)")
            
            dispatchGroup.leave()
        }
        
        dispatchGroup.wait()
    }
    
    /// Function that exercises the extension on Int
    private static func intExtension() {
        print(8.simpleDescription)
        
        var eight = 8
        
        eight.adjust()
        
        print(eight.simpleDescription)
    }
}
