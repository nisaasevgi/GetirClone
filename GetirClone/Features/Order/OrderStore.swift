//
//  OrderStore.swift
//  GetirClone
//
//  Created by Nisa on 24.12.2026.
//

import Foundation
import Observation

@Observable
final class OrderStore{
    private(set) var currentOrder: Order?
    
    func placeOrder(from cart: CartStore){
        guard !cart.items.isEmpty else { return }
        
        currentOrder = Order(items: cart.items, totalPrice: cart.totalPrice)
        cart.removeAll()
    }
}
