//
//  Assessment.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 29.12.25.
//
import SwiftUI

struct AssessmentView: View {
    @Binding var tests: [Test]
    
    var body: some View {
        chat
    }
    
    private var navStack: some View {
        NavigationStack {
            List(tests, id: \.id) { test in
                NavigationLink(test.title, value: test)
            }
            .navigationDestination(for: Test.self) { test in
                ChatView(test: test)
            }
        }
    }
    
    private var chat: some View {
        ChatView(test: KolbeIndexTest())
    }
}

#Preview {
    @Previewable @State var tests: [Test] = [KolbeIndexTest()]
    AssessmentView(tests: $tests)
}
