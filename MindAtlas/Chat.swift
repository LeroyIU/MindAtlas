//
//  Chat.swift
//  GovBot
//
//  Created by Leroy Osagie on 28.10.25.
//
import Foundation
import Combine

class Chat: Identifiable, ObservableObject {
    
    let id: String
    let creationDate: NSDate
    var title: String
    @Published var messages: [Message]
    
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
    
    func reset() {
        messages.removeAll()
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
