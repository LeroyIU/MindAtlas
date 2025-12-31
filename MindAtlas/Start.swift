//
//  Start.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 30.12.25.
//

import SwiftUI
import SwiftData

struct StartPage: View {
    var body: some View {
        dailyTargets
        progress
        recent
        
        .navigationTitle("Start")
    }
    
    var dailyTargets: some View {
        Text("Tagesziele")
    }
    
    var progress: some View {
        Text("Fortschritt")
    }
    
    var recent: some View {
        Text("Letzte Aktivitäten")
    }
}

#Preview {
    StartPage()
}
