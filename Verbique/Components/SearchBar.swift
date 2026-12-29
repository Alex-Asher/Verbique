//
//  SearchBar.swift
//  Verbique
//
//  Created by Alexandre on 27.12.2026.
//

import SwiftUI

struct SearchBar: View {
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
            Text("Search infinitive (e. g. parler)")
        }
        .foregroundStyle(.white)
        .padding(10)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.amethyst))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(.white, lineWidth: 1)
        }
        .padding(.horizontal, 20)
    }
}

#Preview {
    NavigationStack {
        ZStack {
            Color.appBackground
                .ignoresSafeArea()
            
            HStack {
                SearchBar()
            }
        }
    }
}
