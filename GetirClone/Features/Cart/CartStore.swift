//
//  CartStore.swift
//  GetirClone
//
//  Created by Nisa on 18.12.2026.
//

import Foundation
import Observation

@Observable
final class CartStore{
    
    private(set) var items: [CartItem] = []
    
    var totalCount: Int{
        items.reduce(0) { $0 + $1.quantity }
    }
    
    var totalPrice: Double{
        items.reduce(0) { $0 + $1.totalPrice }
    }
    
    func quantity(of product: Product) -> Int{
        items.first { $0.product.id == product.id}?.quantity ?? 0
    }
    
    func canAdd(_ product: Product) -> Bool{
        quantity(of: product) < product.stock
    }
    
    func add(_ product: Product){
        guard canAdd(product) else {
            print("Stok yetersiz: \(product.name)")
            return
        }
    
        if let index = items.firstIndex(where: {$0.product.id == product.id}){
            //ürün sepetteyse adedini arttır
            items[index].quantity += 1
            
            
        } else {
            //ürün sepette yoksa yeni satır ekliyorum
            items.append(CartItem(product: product, quantity: 1))
        }
    }
    
    func remove(_ product: Product){
        guard let index = items.firstIndex(where: { $0.product.id == product.id}) else
        { return
        }
        if items[index].quantity > 1{
            items[index].quantity -= 1
        } else {
            items.remove(at: index)
        }
    }
    func removeAll(){
        items.removeAll()
    }
}
