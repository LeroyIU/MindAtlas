//
//  KolbeIndexTest.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 14.11.25.
//

import Foundation

class KolbeIndexTest: Test {
    
    func loadCatalogue() -> Catalogue {
        let catalogue = Catalogue()
        guard let path = Bundle.main.path(forResource: "KolbeIndex", ofType: "csv"),//path
        let data = FileManager.default.contents(atPath: path),                      //data
              let content = String(data: data, encoding: .utf8) else {
            print("KolbeIndex catalogue not found")
            return catalogue
        }
        catalogue.load(fromCSV: content)
        let totalQuestions = catalogue.branches.map { $0.catalogue.count }.reduce(0, +)
        print("Loaded catalogue of \(catalogue.branches.count) branches with \(totalQuestions) questions.")
        return catalogue
    }
    
    init() {
        let introduction = ""
        let info = """
Was ist der Kolbe Index?

Der Kolbe Index ist ein Verfahren, das beschreibt, wie Menschen Aufgaben ganz natürlich angehen. Es werden nicht Gefühle, Einstellungen oder die Intelligenz gemessen, sondern die Art, wie jemand ins Handeln kommt. Der Test zeigt, wie du typischerweise Informationen verarbeitest, Pläne umsetzt, mit Veränderungen umgehst und Dinge praktisch anpackst.

Der Kolbe Index unterscheidet vier sogenannte Action Modes, also vier Bereiche deines Arbeits und Handlungsstils:
    •    Fact Finder beschreibt, wie du Informationen sammelst und prüfst.
    •    Follow Thru beschreibt, wie du Struktur, Ordnung und Abläufe gestaltest.
    •    Quick Start beschreibt, wie du mit Risiko, Unsicherheit und neuen Ideen umgehst.
    •    Implementor beschreibt, wie du mit Dingen im Raum arbeitest, also mit Formen, Materialien und praktischen Lösungen.

Das Ergebnis zeigt für jeden dieser Bereiche eine Ausprägung, die von niedrig über mittel bis hoch reichen kann. Alle Ausprägungen werden als Stärken verstanden, nur auf unterschiedliche Weise. Manche Menschen vereinfachen lieber, andere gehen gerne in die Tiefe, beides kann in verschiedenen Situationen sehr wertvoll sein.

Wie kann dir der Test helfen?

Der Kolbe Index kann dir helfen, deinen eigenen Arbeitsstil besser zu verstehen. Du kannst erkennen, welche Arten von Aufgaben dir leichtfallen, welche dich eher anstrengen und in welchen Situationen du besonders gut zur Geltung kommst. Das kann hilfreich sein, um mit dir selbst fairer umzugehen, deine Arbeit besser zu strukturieren und Missverständnisse in Zusammenarbeit mit anderen zu reduzieren.

Wichtige Hinweise

Der Kolbe Index ist kein medizinisches Diagnoseverfahren und ersetzt keine ärztliche oder psychotherapeutische Behandlung. Die Ergebnisse liefern Hinweise darauf, wie du Aufgaben natürlicherweise angehst, sie sagen jedoch nichts darüber aus, ob du „richtig“ oder „falsch“ bist und sie bewerten auch nicht deine Leistungsfähigkeit oder deinen Wert als Person.

In MindAtlas werden die Ergebnisse genutzt, um dir einen besseren Überblick über deinen eigenen Stil zu geben und dir Reflexionsimpulse anzubieten, nicht um dich zu bewerten.
"""
        super.init(title: "Kolbe Index", info: info, introduction: introduction)
        catalogue = loadCatalogue()
    }
    
    override func getScore() -> [Int] {
        guard answers.count == catalogue.count else {return [0,0,0,0]}
        
        let factFinderScores = Array(answers[0..<10])
        let followThruScores = Array(answers[10..<20])
        let quickStartScores = Array(answers[20..<30])
        let implementorScores = Array(answers[30..<40])
        
        let factFinderScore = calculateScore(factFinderScores)
        let followThruScore = calculateScore(followThruScores)
        let quickStartScore = calculateScore(quickStartScores)
        let implementorScore = calculateScore(implementorScores)
        
        return [factFinderScore, followThruScore, quickStartScore, implementorScore]
    }
    
    func calculateScore(_ scores: [Int]) -> Int {
        var totalScore = 0
        for score in scores {
            totalScore += score
        }
        return totalScore/scores.count
    }
    
    func KolbeBranchesAsArray(input: [KolbeBranches]) -> [[String]] {
        var result = [[String]]()
        var branches = [String]()
        for branch in input {
            result.append([String]())
            branches.append(branch.name)
            let last = result.indices.last
            result[last!].append(contentsOf: branch.content)
        }
        return result
    }
}

struct KolbeBranches{
    let name: String
    var content: [String]
}

