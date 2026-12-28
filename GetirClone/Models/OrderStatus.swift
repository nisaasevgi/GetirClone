//
//  OrderStatus.swift
//  GetirClone
//
//  Created by Nisa on 23.12.2026.
//

import Foundation

enum OrderStatus:Int, CaseIterable {
    case preparing
    case onTheWay
    case delivered
    
    var title: String {
        switch self {
        case .preparing: return "Hazırlanıyor"
        case .onTheWay: return "Yolda"
        case .delivered: return "Teslim edildi"
        }
    }
    
    var icon: String {
        switch self{
        case .preparing: return "bag.fill"
        case .onTheWay: return "scooter"
        case .delivered: return "house.fill"
        }
    }
    
    var next: OrderStatus? {
        switch self {
        case .preparing: return .onTheWay
        case .onTheWay: return .delivered
        case .delivered: return  nil
        }
    }
}
