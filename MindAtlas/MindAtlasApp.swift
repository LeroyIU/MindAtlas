//
//  MindAtlasApp.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 13.11.25.
//

import SwiftUI
import SwiftData

@main
struct MindAtlasApp: App {
    let tests: [KolbeIndexTest] = [KolbeIndexTest()]
    var body: some Scene {
        WindowGroup {
            ContentView(tests: tests)
        }
        .modelContainer(for: Habit.self, inMemory: false)
    }
}

#Preview(){
    ContentView(tests: [KolbeIndexTest()])
}

