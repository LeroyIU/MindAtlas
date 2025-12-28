//
//  Test.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 13.11.25.
//

import Foundation
import SwiftUI

class Test: Identifiable, Hashable {
    static func == (lhs: Test, rhs: Test) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    let id: UUID
    let title: String
    let chat: Chat
    var introduction: String = ""
    var info: String = ""
    
    @ObservedObject var catalogue: Catalogue
    var answers: [Int] = []
    
    init(title: String) {
        self.id = UUID()
        self.title = title
        self.chat = Chat(title: title)
        catalogue = Catalogue()
    }
    
    init(title: String, info: String, introduction: String) {
        self.id = UUID()
        self.title = title
        self.chat = Chat(title: title)
        self.info = info
        self.introduction = introduction
        catalogue = Catalogue()
    }
    
    func loadCatalogue() -> [[String]] {
        return [[String]]()
    }
    
    func getNextQuestion() -> Question? {
        return nil
    }
    
    func submitAnswer(answer input: String) -> Bool {
        let score = Int(input) ?? 0
        guard score > 0 && score < 6 else {return false}
        answers.append(score)
        return true
        
    }
    
    func getScore() -> Result {
        return Result(title: "Testergebnis", scores: [0, 0, 0, 0], labels: ["A", "B", "C", "D"], description: "Keine Beschreibung verfügbar")
    }
    
    func begin() {
        chat.addSystemMsg(fromString: introduction)
        chat.addSystemMsg(fromString: getNextQuestion()?.text ?? "")
    }
    
    func reset() {
        chat.reset()
        catalogue.reset()
        answers.removeAll(keepingCapacity: true)
        begin()
    }
}
