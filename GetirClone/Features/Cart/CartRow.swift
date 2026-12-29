//
//  CartRow.swift
//  GetirClone
//
//  Created by Nisa on 21.12.2026.
//

import SwiftUI

struct CartRow: View {
    let item: CartItem
    let canAdd: Bool
    let onAdd: () -> Void
    let onRemove: () -> Void
    
    var body: some View {
        HStack(spacing: 12){
            Text(item.product.icon)
                .font(.system(size: 32))
                .frame(width: 56,height: 56)
                .background(Color.brandPurple.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            
            VStack(alignment: .leading, spacing: 4){
                Text(item.product.name)
                    .font(.subheadline.weight(.semibold))
                
                Text(item.product.unit)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                
                Text(item.totalPrice, format: .currency(code: "TRY"))
                    .font(.subheadline)
                    .foregroundStyle(Color.brandPurple)
            }
            Spacer()
            QuantityStepper(quantity: item.quantity , canAdd: canAdd, onAdd: onAdd, onRemove: onRemove)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    CartRow(
        item: CartItem(
            product: Product(id: 7, name: "Çikolata",unit: "80 g", price: 35, categoryId: 2, stock: 10, icon: "🍫"),
            quantity: 2
        ),
        canAdd: true,
        onAdd: {},
        onRemove: {}
    )
    .padding()
}
