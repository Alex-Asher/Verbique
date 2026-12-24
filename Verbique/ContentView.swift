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
        List(data.verbs) { verb in
            VStack(alignment: .leading) {
                Text(verb.infinitive)
                Text(verb.translation)
            }
        }
    }
}

#Preview {
    ContentView()
}
