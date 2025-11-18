//
//  Input.swift
//  GovBot
//
//  Created by Leroy Osagie on 29.10.25.
//

import SwiftUI

struct InputView: View {
    @State private var input = ""
    @State private var documents: [FileDocument] = []
    var inputLabel: String
    
    
    var body: some View {
        HStack{
            //Documents
            Button{
                //todo
            } label: {
                Image(systemName:
                        documents.isEmpty ? "plus.circle" : "plus.circle.fill")
            }
            .badge(documents.count)
            //Input
            TextField(inputLabel, text: $input)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                
            //Submit
            Button{
                print("Neuer Vorgang: \(input)")
                //Use input before clearing it
                input = ""
            } label: {
                Image(systemName: "paperplane.fill")
            }
        }
        .padding()
        .background(.ultraThinMaterial)
        
    }
}

#Preview {
    InputView(inputLabel: "Neuen Vorgang erstellen")
}
