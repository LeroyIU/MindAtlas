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
        NavigationStack {
            List(tests, id: \.id) { test in
                NavigationLink(test.title, value: test)
            }
            .navigationDestination(for: Test.self) { test in
                ChatView(test: test)
            }
        }
    }
}

#Preview {
    @Previewable @State var tests: [Test] = [KolbeIndexTest()]
    AssessmentView(tests: $tests)
}
