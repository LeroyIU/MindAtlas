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
    
    private func addMessage(_ message: Message) {
        messages.append(message)
    }
 
    func addSystemMsg(fromString message: String) {
        let msg = Message(text: message, date: NSDate.init(), author: Author.SYSTEM)
        addMessage(msg)
    }
    
    func addUserMsg(message: String) {
        let msg = Message(text: message, date: NSDate.init(), author: Author.USER)
        addMessage(msg)
    }
}

struct Message: Hashable {
    let text: String
    let date: NSDate
    let author: Author
}

enum Author: String, Codable {
    case SYSTEM
    case USER
}
