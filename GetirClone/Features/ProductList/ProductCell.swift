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
        VStack(alignment: .leading, spacing: 4) {
            
            ZStack(alignment: .topTrailing){
                RoundedRectangle(cornerRadius: 12)
                    .fill(.background)
                    .overlay{
                        RoundedRectangle(cornerRadius:12)
                            .stroke(Color.cardBackground, lineWidth: 2)
                    }
                    .overlay{
                        Text(product.icon)
                            .font(.system(size: 40))
                    }
                
                Group{
                    if quantity == 0 {
                        addButton
                    } else {
                        QuantityStepper(quantity: quantity, canAdd: canAdd, onAdd: onAdd, onRemove: onRemove)
                    }
                }
                .padding(4)
            }
            .aspectRatio(1, contentMode: .fit)
            .animation(.snappy, value: quantity)
            .padding(.bottom, 4)
            
            Text(product.price, format: .currency(code: "TRY"))
                .font(.subheadline.weight(.bold))
                .foregroundStyle(Color.brandPurple)
            Text(product.name)
                .font(.subheadline)
                .foregroundStyle(.primary)
                .lineLimit(2)
            Text(product.unit)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
    private var addButton: some View {
        Button(action: onAdd){
            Image(systemName: "plus")
                .font(.subheadline.weight(.bold))
                .foregroundStyle(Color.brandPurple)
                .frame(width: 28, height: 28)
                .background(.background)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.cardBackground, lineWidth: 1.5)
                        }
                        .shadow(color: .black.opacity(0.08), radius: 2, y: 1)
        }
        .disabled(!canAdd)
        .opacity(canAdd ? 1 : 0.5)
    }
}


#Preview {
    HStack(alignment: .top, spacing: 12) {
        ProductCell(
            product: Product(id: 1, name: "Su", unit: "0,5 L", price: 12.5, categoryId: 1, stock: 20, icon: "💧"),
            quantity: 0, canAdd: true, onAdd: {}, onRemove: {}
        )
        ProductCell(
            product: Product(id: 8, name: "Cips", unit: "150 g", price: 40, categoryId: 2, stock: 2, icon: "🥔"),
            quantity: 2, canAdd: false, onAdd: {}, onRemove: {}
        )
        ProductCell(
            product: Product(id: 20, name: "Avokado", unit: "1 adet", price: 35, categoryId: 4, stock: 0, icon: "🥑"),
            quantity: 0, canAdd: false, onAdd: {}, onRemove: {}
        )
    }
    .padding()
}
