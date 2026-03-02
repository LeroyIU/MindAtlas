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
        let categoryCount = Set(catalogue.questions.map(\.category)).count
        print("Loaded catalogue of \(categoryCount) branches with \(catalogue.questions.count) questions.")
        return catalogue
    }
    
    init() {
        let introduction = "Beantworte die Fragen einfach mit Zahlen von 1 bis 10. 1 bedeutet trifft kaum zu, 10 bedeutet trifft stark zu. Nach Beantwortung dieser Fragen erhalten Sie ein Ergebnis, das Ihnen hilft, besser zu verstehen, wie Sie arbeiten und wie Sie Ihre Ziele erreichen können."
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
    
    override func getScore() -> Result {
        let dict = catalogue.getScore()
        var scores: [Double] = []
        var labels: [String] = []
        for (key, value) in dict {
            labels.append(key)
            scores.append(value)
        }
        let resultInterpretation = """
            Faktenfinder (Fact Finder)
            Diese Kategorie beschreibt, wie stark du Informationen sammelst und analysierst, bevor du handelst. Ein hoher Wert deutet darauf hin, dass du gern recherchierst, Details prüfst, Risiken durchdenkst und Entscheidungen auf eine solide Wissensbasis stellst. Ein niedrigerer Wert spricht eher für einen pragmatischen Umgang mit Informationen, bei dem du mit dem genannten Rahmen arbeitest und lieber zügig in die Umsetzung gehst.

            Strukturierer (Follow Thru)
            Diese Kategorie zeigt, wie wichtig dir Ordnung, Prozesse und klare Abläufe sind. Ein hoher Wert bedeutet, dass du gern planst, Strukturen aufbaust, Schritte definierst und Dinge systematisch zu Ende bringst. Ein niedrigerer Wert weist darauf hin, dass du flexibler und spontaner vorgehst, dich nicht gern an starre Pläne bindest und lieber situativ organisierst.

            Unterstützer (Quick Start)
            Diese Kategorie steht für deinen Umgang mit Unsicherheit, Veränderung und Innovation. Ein hoher Wert deutet darauf hin, dass du gern Neues ausprobierst, schnell entscheidest, Risiken akzeptierst und durch Experimentieren vorankommst. Ein niedrigerer Wert spricht eher für Stabilitätsorientierung, vorsichtiges Vorgehen und den Wunsch, Veränderungen erst dann zu machen, wenn sie gut begründet und sicher sind.

            Implementierer (Implemento
            Diese Kategorie beschreibt, wie stark du über das „Anfassen“ und das Konkrete arbeitest, also über greifbare Lösungen, Materialien, Prototypen oder praktische Umsetzung. Ein hoher Wert steht oft für eine Vorliebe für praktische, realitätsnahe Lösungen und das Lernen durch Tun. Ein niedrigerer Wert deutet darauf hin, dass du eher abstrakt, konzeptionell oder digital arbeitest und weniger Bedarf hast, Dinge physisch zu gestalten oder zu testen.
            """
        
        return Result(title: "Kolbe Index Bewertung", scores: scores, labels: labels, description: resultInterpretation)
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
    
    override func getNextQuestion() -> Question? {
        return catalogue.getNextQuestion() ?? nil
    }
}

struct KolbeBranches{
    let name: String
    var content: [String]
}

