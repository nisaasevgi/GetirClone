//
//  OrderStore.swift
//  GetirClone
//
//  Created by Nisa on 24.12.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class OrderStore{
    
    private(set) var currentOrder: Order?
    private var trackingTask: Task<Void, Never>?
    
    func placeOrder(from cart: CartStore){
        guard !cart.items.isEmpty else { return }
        
        currentOrder = Order(items: cart.items, totalPrice: cart.totalPrice)
        cart.removeAll()
        startTracking()
    }
    
    private func startTracking(){
        trackingTask?.cancel()
        
        trackingTask = Task {
            while currentOrder?.status.next != nil {
                try? await Task.sleep(for: .seconds(2))
                if Task.isCancelled { return }
                currentOrder?.advance()
            }
            
            try? await Task.sleep(for: .seconds(3))
            if Task.isCancelled { return }
            currentOrder = nil
        }
    }
}
