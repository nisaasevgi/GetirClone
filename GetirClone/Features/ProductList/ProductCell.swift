//
//  ProductCell.swift
//  GetirClone
//
//  Created by Nisa on 18.12.2026.
//

import SwiftUI

struct ProductCell: View {
    let product: Product
    let quantity: Int
    let canAdd: Bool
    let onAdd: () -> Void
    let onRemove: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            
            ZStack(alignment: .topTrailing){
                Text(product.icon)
                    .font(.system(size: 48))
                    .frame(maxWidth: .infinity)
                    .frame(height: 110)
                    .background(Color.brandPurple.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
                Group{
                    if quantity == 0 {
                        addButton
                    } else {
                        QuantityStepper(quantity: quantity, canAdd: canAdd, onAdd: onAdd, onRemove: onRemove)
                    }
                }.padding(10)
            }
            .animation(.snappy, value: quantity)
            
            Text(product.price, format: .currency(code: "TRY"))
                .font(.headline)
                .foregroundStyle(Color.brandPurple)
            Text(product.name)
                .font(.subheadline)
                .foregroundStyle(.primary)
                .lineLimit(2)
        }
    }
    private var addButton: some View {
        Button(action: onAdd){
            Image(systemName: "plus")
                .font(.headline)
                .foregroundStyle(Color.brandPurple)
                .frame(width: 32, height: 32)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius:10))
                .shadow(color: .black.opacity(0.1), radius: 5, y:2)
        }
        .disabled(!canAdd)
        .opacity(canAdd ? 1 : 0.5)
    }
}


#Preview {
    HStack(spacing: 16) {
        ProductCell(
            product: Product(id: 1, name: "Su 0,5 L", price: 12.5, categoryId: 1, stock: 20, icon: "drop.fill"),
            quantity: 0, canAdd: true, onAdd: {}, onRemove: {}
        )
        ProductCell(
            product: Product(id: 5, name: "Cips", price: 40, categoryId: 2, stock: 2, icon: "leaf.fill"),
            quantity: 2, canAdd: false, onAdd: {}, onRemove: {}
        )
    }
    .padding()
}
