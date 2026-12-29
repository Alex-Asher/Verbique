//
//  VerbRow.swift
//  Verbique
//
//  Created by Alexandre on 24.12.2026.
//

import SwiftUI

struct VerbRow: View {
    let verb: Verb
    
    var body: some View {
        HStack {
            Circle()
                .fill(.green)
                .frame(width: 8, height: 8)
                .padding(.horizontal, 20)
            
            VStack(alignment: .leading) {
                Text(verb.infinitive)
                    .fontWeight(.bold)
                
                HStack {
                    Text(verb.translation)
                    Text("·")
                    Text(verb.group)
                    Text("·")
                    Text(verb.conjugationType)
                }
            }
            .foregroundStyle(.black)
            
            Spacer()
        }
        .padding(.vertical, 13)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.cardBackground))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(.white, lineWidth: 1)
        }
    }
}

#Preview {
    NavigationStack {
        VerbRow(
            verb: Verb(
                id: "parler",
                infinitive: "parler",
                translation: "to speak",
                group: "1st",
                conjugationType: "regular",
                conjugations: []
            )
        )
        .padding()
    }
}
