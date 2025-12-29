//
//  Branches.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 17.11.25.
//

import Foundation
import Combine

class Catalogue: ObservableObject {
    
    private(set) var questions: [Question] = []
    private var unused: [Question] = []
    private var used: [Question] = []
    @Published var count: Int = 0
    
    func addQuestion(category: String, question: String) {
        let question = Question(text: question, category: category)
        addQuestion(question: question)
    }
    
    func addQuestion(question: Question) {
        questions.append(question)
        unused.append(question)
    }
    
    func getBranch(forName name: String) -> [Question] {
        var branch = [Question]()
        for question in questions {
            if question.category == name {
                branch.append(question)
            }
        }
        return branch
    }
    
    func load(fromCSV content: String) {
        let lines = content.components(separatedBy: .newlines)
        if lines.count == 0 {
            print("Content is empty")
            return
        }
        for line in lines.dropFirst() {
            let column = line.components(separatedBy: ";")
            guard column.count >= 2 else {continue}
            let question = column[0]
            let category = column[1]
            addQuestion(category: category, question: question)
        }
    }
    
    func getNextQuestion() -> Question? {
        guard !unused.isEmpty else {return nil}
        let question = unused.randomElement()!
        unused.remove(at: unused.firstIndex(of: question)!)
        used.append(question)
        return question
    }
    
    func hasNextQuestion() -> Bool {
        return !unused.isEmpty
    }
    
    func setAnswer(answer: String) {
        used.last!.answer = answer
        count = used.count
    }
    
    func getScore() -> [String:Double]{
        var result = [String: Double]()
        var sum = [String: Int]()
        var count = [String: Int]()
        for question in used {
            guard let answerText = question.answer, let answerValue = Int(answerText) else { continue }
            let currentSum = sum[question.category] ?? 0
            let currentCount = count[question.category] ?? 0
            sum[question.category] = currentSum + answerValue
            count[question.category] = currentCount + 1
        }
        for (branch, s) in sum {
            let c = count[branch] ?? 1
            result[branch] = Double(s) / Double(c)
        }
        return result
    }
    
    func getUsedQuestionsCount() -> Int {
        return used.count
    }
    
    func reset() {
        unused = questions
        used.removeAll()
        count = 0
    }
}

class Question: Identifiable, Hashable {
    let id: UUID
    let text: String
    let category: String
    var answer: String?
    
    init(text: String, category: String, answer: String? = nil) {
        self.id = UUID()
        self.text = text
        self.category = category
        self.answer = answer
    }
    
    static func == (lhs: Question, rhs: Question) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
