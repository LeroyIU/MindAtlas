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
                StartPage()
            }
            .tabItem { Label("Start", systemImage: "house") }
            NavigationStack {
                AssessmentView(tests: $tests)
                    
            }
            .tabItem { Label("Assessment", systemImage: "chart.line.text.clipboard") }
            NavigationStack {
                HabitView()
            }
            .tabItem { Label("Habits", systemImage: "calendar")}
            NavigationStack {
                ProfileView()
            }
            .tabItem { Label("Profile", systemImage: "person.crop.circle") }
        }
    }
}

#Preview {
    let tests: [KolbeIndexTest] = [KolbeIndexTest()]
    ContentView(tests: tests)
}
