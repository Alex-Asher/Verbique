//
//  ConjugationForm.swift
//  Verbique
//
//  Created by Alexandre on 24.12.2026.
//

import Foundation

struct ConjugationForm: Codable, Hashable {
    let pronounKey: String
    let pronoun: String
    let form: String
    let displayForm: String
    let acceptedForms: [String]?
    let acceptedDisplayForms: [String]?
}
