//
//  Category.swift
//  GetirClone
//
//  Created by Nisa on 16.12.2026.
//

import Foundation

struct Category: Codable, Identifiable, Hashable {
    let id: Int
    let name: String
    let icon: String
}
