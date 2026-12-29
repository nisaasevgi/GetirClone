//
//  Product.swift
//  GetirClone
//
//  Created by Nisa on 16.12.2026.
//

import Foundation

struct Product: Codable, Identifiable {
    let id: Int
    let name: String
    let unit: String
    let price: Double
    let categoryId: Int
    let stock: Int
    let icon: String
}
