//
//  JSONVerbData.swift
//  Verbique
//
//  Created by Alexandre on 24.12.2026.
//

import Foundation

struct JSONVerbData: Codable, Hashable {
    let schemaVersion: Int
    let language: String
    let verbs: [Verb]
}
