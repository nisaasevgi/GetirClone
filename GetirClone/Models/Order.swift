//
//  Order.swift
//  GetirClone
//
//  Created by Nisa on 23.12.2026.
//

import Foundation

struct Order: Identifiable{
    let id = UUID()
    let items: [CartItem] //siparişteki ürünler ve adetleri
    let totalPrice: Double
    let createdAt = Date() //şuanki tarih
    private(set) var status: OrderStatus = .preparing //status doğrudan değiştirilemez
    
    init(items: [CartItem], totalPrice: Double){
        self.items = items
        self.totalPrice = totalPrice
    }
    
    mutating func advance() {
        guard let nextStatus = status.next else { return }
        status = nextStatus
    }
}
