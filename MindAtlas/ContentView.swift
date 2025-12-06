//
//  ContentView.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 13.11.25.
//

import SwiftUI

struct ContentView: View {
    var tests: [KolbeIndexTest] = []
    var body: some View {
        NavigationStack {
            List(tests, id: \.id) { test in
                NavigationLink(test.title, value: test)
            }
            .navigationDestination(for: KolbeIndexTest.self) { test in
                ChatView(test: test)
            }
        }
    }
}

#Preview {
    let tests: [KolbeIndexTest] = [KolbeIndexTest()]
    ContentView(tests: tests)
}
