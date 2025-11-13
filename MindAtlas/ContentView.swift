//
//  ContentView.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 13.11.25.
//

import SwiftUI

struct ContentView: View {
    var tests: [Test] = []
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
