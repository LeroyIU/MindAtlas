//
//  ContentView.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 13.11.25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State var tests: [Test] = []
    var body: some View {
        TabView {
            NavigationStack {
                HabitView()
            }
            .tabItem { Label("Habits", systemImage: "calendar")}
            NavigationStack {
                AssessmentView(tests: $tests)
            }
            .tabItem { Label("Assessment", systemImage: "chart.line.text.clipboard") }
        }
    }
}

#Preview {
    let tests: [KolbeIndexTest] = [KolbeIndexTest()]
    ContentView(tests: tests)
}
