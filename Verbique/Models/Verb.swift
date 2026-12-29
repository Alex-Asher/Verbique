//
//  Verb.swift
//  Verbique
//
//  Created by Alexandre on 24.12.2026.
//

import Foundation

struct Verb: Codable, Identifiable, Hashable {
    let id: String
    let infinitive: String
    let translation: String
    let group: String
    let conjugationType: String
    let conjugations: [Conjugation]
}
