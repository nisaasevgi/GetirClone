//
//  CartItem.swift
//  GetirClone
//
//  Created by Nisa on 18.12.2026.
//

import Foundation

struct CartItem: Identifiable{
    let product: Product
    var quantity: Int //kaç tane
    
    var id: Int{ product.id }//hesaplanan özellik, her istendiğinde hesaplanıyor
    
    var totalPrice: Double {
        product.price * Double(quantity)
    }
}
