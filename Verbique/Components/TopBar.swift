//
//  TopBar.swift
//  Verbique
//
//  Created by Alexandre on 29.12.2026.
//

import SwiftUI

struct TopBar: View {
    let verbs: [Verb]
    
    var body: some View {
        HStack() {
            Text("French Conjugations")
                .fontWeight(.bold)
                .foregroundStyle(.white)
            
            Spacer()
            
            Text("\(verbs.count) Verbs")
                .font(.subheadline)
                .foregroundStyle(.white)
                .padding(10)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.amethyst))
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(.white, lineWidth: 1)
                }
        }
        .padding(.top, 5)
        .padding(.horizontal, 20)
        
        SearchBar()
        
        HStack {
            Text("Infinitives")
            Spacer()
            Text("Tap to study")
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 20)
        .padding(.vertical, 10)
    }
}

#Preview {
    let data: JSONVerbData = Bundle.main.decode("verbs.json")
    
    NavigationStack {
        ZStack {
            Color.appBackground
                .ignoresSafeArea()
            
            VStack {
                TopBar(verbs: data.verbs)
            }
        }
    }
}
