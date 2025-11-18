//
//  Branches.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 17.11.25.
//

import Foundation

class Catalogue {
    
    private(set) var branches: [Branch] = []
    private(set) var count = 0
    
    func addBranch(branch: Branch) {
        branches.append(branch)
    }
    
    func addQuestion(branch: String, question: String) {
        let branch = getOrCreateBranch(name: branch)
        branch.addQuestion(question: question)
        count = branches.map { $0.catalogue.count }.reduce(0, +)
    }
    
    func getBranch(forName name: String) -> Branch? {
        for branch in branches {
            if branch.name == name {
                return branch
            }
        }
        return nil
    }
    
    private func getOrCreateBranch(name: String) -> Branch {
        if let branch = getBranch(forName: name) {
            return branch
        } else {
            let branch = Branch(name: name)
            branches.append(branch)
            return branch
        }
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
            let branch = column[1]
            addQuestion(branch: branch, question: question)
        }
    }
}

class Branch: Identifiable, Hashable {
    
    let id: UUID
    let name: String
    private(set) var catalogue: [String]
    private(set) var unused: [String]
    private(set) var used: [String]
    
    init(name: String) {
        id = UUID()
        self.name = name
        catalogue = [String]()
        unused = [String]()
        used = [String]()
    }
    
    init(name: String, catalogue: [String]) {
        id = UUID()
        self.name = name
        self.catalogue = catalogue
        unused = catalogue
        used = [String]()
    }
    
    static func == (lhs: Branch, rhs: Branch) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    func setCatalogue(_ catalogue: [String]) {
        guard catalogue.isEmpty else { return }
        self.catalogue = catalogue
        reset()
    }
    
    func reset() {
        unused = catalogue
        used = [String]()
    }
    
    func addQuestion(question: String) {
        catalogue.append(question)
        reset()
    }
    
    func getNext() -> String? {
        if let next = unused.popLast() {
            used.append(next)
            return next
        }
        return nil
    }
}
