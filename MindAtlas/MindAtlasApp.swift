//
//  MindAtlasApp.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 13.11.25.
//

import SwiftUI

@main
struct MindAtlasApp: App {
    let tests: [KolbeIndexTest] = [KolbeIndexTest()]
    var body: some Scene {
        WindowGroup {
            ContentView(tests: tests)
        }
    }
}

#Preview(){
    ContentView(tests: [KolbeIndexTest()])
}
