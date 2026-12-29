//
//  ContentView.swift
//  Verbique
//
//  Created by Alexandre on 20.12.2026.
//

import SwiftUI

struct ContentView: View {
    let data: JSONVerbData = Bundle.main.decode("verbs.json")
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground
                    .ignoresSafeArea()
                
                VStack {
                    TopBar(verbs: data.verbs)
                    
                    ScrollView {
                        LazyVStack {
                            ForEach(data.verbs) { verb in
                                NavigationLink(value: verb) {
                                    VerbRow(verb: verb)
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    Spacer()
                }
            }
            .navigationTitle("Verbique")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            
            .navigationDestination(for: Verb.self) { verb in
                VerbDetailView(verb: verb)
            }
        }
    }
}

#Preview {
    ContentView()
}
