//
//  Conjugation.swift
//  Verbique
//
//  Created by Alexandre on 24.12.2026.
//

import Foundation

struct Conjugation: Codable, Hashable {
    let mood: String
    let tense: String
    let forms: [ConjugationForm]
}
