//
//  ResultView.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 05.12.25.
//

import SwiftUI
import Charts

struct Result: Identifiable, Hashable {
    var id: UUID = UUID()
    var title: String
    /// Werte des Kolbe Index (z.B. 4 Dimensionen: Fact Finder, Follow Thru, Quick Start, Implementor)
    var scores: [Double]
    /// Optionale Labels je Dimension
    var labels: [String] = ["Fact Finder", "Follow Thru", "Quick Start", "Implementor"]
    //Beschreibung
    var description: String

    init(title: String, scores: [Double], labels: [String]? = nil, description: String = "") {
        self.title = title
        self.scores = scores
        if let labels = labels, labels.count == scores.count {
            self.labels = labels
        } else if labels != nil {
            // Falls Labels übergeben wurden, aber nicht passen, generische Labels erzeugen
            self.labels = scores.enumerated().map { "Bewertung \($0.offset + 1)" }
        }
        self.description = description
    }
}

/// Einzelner Datenpunkt für das Chart
private struct ResultBar: Identifiable {
    let id = UUID()
    let label: String
    let value: Double
}

struct ResultView: View {
    let result: Result

    private var bars: [ResultBar] {
        let labels = result.labels
        return result.scores.enumerated().map { idx, val in
            let safeLabel = idx < labels.count ? labels[idx] : "Bewertung \(idx + 1)"
            return ResultBar(label: safeLabel, value: val)
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Ergebnisse")
                .font(.title.bold())
                .accessibilityAddTraits(.isHeader)
            Text(result.title)
                .font(.title2).bold()
                .accessibilityAddTraits(.isHeader)

            Chart(bars) { bar in
                BarMark(
                    x: .value("Dimension", bar.label),
                    y: .value("Wert", bar.value)
                )
                .foregroundStyle(by: .value("Dimension", bar.label))
                .annotation(position: .top, alignment: .center) {
                    Text(String(format: "%.0f", bar.value))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .chartYAxis {
                AxisMarks(position: .leading) { value in
                    AxisGridLine()
                    AxisValueLabel()
                }
            }
            .chartXAxis {
                AxisMarks(values: bars.map { $0.label }) { value in
                    AxisValueLabel(centered: true)
                }
            }
            .chartLegend(.visible)
            .frame(minHeight: 240)
            //.animation(.easeInOut, value: bars)

            // Optional: kleine Erklärung
            Text("Beschreibung:")
                .font(.title2)
                .bold()
            ScrollView() {
                Text(result.description)
                    .font(.caption)
            }
        }
        .padding()
    }
}

#Preview("ResultView – Beispiel") {
    // Beispielwerte (0–10 oder 0–100 je nach Skala)
    let example = Result(
        title: "Kolbe Index",
        scores: [7, 5, 9, 3],
        labels: ["Fact Finder", "Follow Thru", "Quick Start", "Implementor"]
    )
    ResultView(result: example)
}
