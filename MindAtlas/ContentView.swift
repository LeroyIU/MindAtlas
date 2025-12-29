//
//  ContentView.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 13.11.25.
//

import SwiftUI

struct ContentView: View {
    @State var tests: [Test] = []
    var body: some View {
        TabView {
            AssessmentView(tests: $tests)
                .tabItem { Label("Assessment", systemImage: "chart.line.text.clipboard") }

            HabitView()
                .tabItem { Label("Habits", systemImage: "calendar") }
        }
    }
}

#Preview {
    let tests: [KolbeIndexTest] = [KolbeIndexTest()]
    ContentView(tests: tests)
}
