//
//  QuantityStepper.swift
//  GetirClone
//
//  Created by Nisa on 21.12.2026.
//

import SwiftUI

struct QuantityStepper: View {
    let quantity: Int
    let canAdd: Bool
    let onAdd: () -> Void
    let onRemove: () -> Void
    
    var body: some View {
        HStack(spacing: 0) {
            Button(action: onRemove){
                Image(systemName: quantity == 1 ? "trash": "minus")
                    .frame(width: 30, height: 20)
            }
            Text("\(quantity)")
                .frame(minWidth: 24)
            
            Button(action: onAdd){
                Image(systemName: "plus")
                    .frame(width: 30, height: 30)
            }
            .disabled(!canAdd)
            .opacity(canAdd ? 1 : 0.5)
        }
        .font(.subheadline.weight(.semibold))
        .foregroundStyle(.white)
        .background(Color.brandPurple)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .buttonStyle(.borderless)
    }
}


#Preview {
    VStack(spacing: 16) {
        QuantityStepper(quantity: 1, canAdd: true, onAdd: {}, onRemove: {})
        QuantityStepper(quantity: 2, canAdd: true, onAdd: {}, onRemove: {})
        QuantityStepper(quantity: 3, canAdd: false, onAdd: {}, onRemove: {})
    }
    .padding()
}
