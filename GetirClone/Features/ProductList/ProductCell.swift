//
//  ProductCell.swift
//  GetirClone
//
//  Created by Nisa on 18.12.2026.
//

import SwiftUI

struct ProductCell: View {
    let product: Product
    let onAdd: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ZStack(alignment: .topTrailing){
                Image(systemName: product.icon)
                    .font(.system(size:40))
                    .foregroundStyle(Color.brandPurple)
                    .frame(maxWidth: .infinity)
                    .frame(height: 100)
                    .background(Color.brandPurple.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius:10))
                
                Button(action: onAdd){
                    Image(systemName: "plus")
                        .font(.headline)
                        .foregroundStyle(Color.brandPurple)
                        .frame(width: 30, height: 30)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .shadow(color: .black.opacity(0.1), radius: 4, y: 2)
                    
                }
                .padding(5)
            }
            Text(product.price, format: .currency(code: "TRY"))
                .font(.headline)
                .foregroundStyle(Color.brandPurple)
            Text(product.name)
                .font(.subheadline)
                .foregroundStyle(.primary)
                .lineLimit(2)
        }
    }
}

#Preview {
    ProductCell(
           product: Product(id: 1, name: "Su 0,5 L", price: 12.5, categoryId: 1, stock: 20, icon: "drop.fill"),
           onAdd: { print("Eklendi") }
       )
       .frame(width: 170)
       .padding()
   }
