//
//  Chat.swift
//  GovBot
//
//  Created by Leroy Osagie on 28.10.25.
//
import Foundation

class Chat: Identifiable {
    
    let id: String
    let creationDate: NSDate
    var title: String
    var messages: [Message]
    
    init(title: String) {
        self.id = UUID().uuidString
        self.creationDate = NSDate.init()
        self.title = title
        messages = []
    }
    
    func addMessage(_ message: Message) {
        messages.append(message)
    }
    
}
