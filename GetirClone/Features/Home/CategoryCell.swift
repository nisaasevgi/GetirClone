//
//  CategoryCell.swift
//  GetirClone
//
//  Created by Nisa on 18.12.2026.
//

import SwiftUI

struct CategoryCell: View {
    let category: Category
    let productCount: Int
    
    var body: some View {
        ZStack(alignment: .bottomTrailing){
            
            Color.cardBackground
            
            Text(category.icon)
                .font(.system(size: 60))
                .offset(x: 10, y:10)
            
            VStack(alignment: .leading, spacing: 2){
                Text(category.name)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
                    .lineLimit(2)
                Text("(\(productCount))")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(10)
            .frame(maxWidth: .infinity,maxHeight: .infinity,alignment: .topLeading)
        }
        .aspectRatio(1, contentMode: .fit)//genişlik yükseklik oranı 1 yani kare
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}

#Preview {
    CategoryCell(
        category: Category(id: 1, name: "İçecekler", icon: "🥤"),
        productCount: 6
    )
    .frame(width: 120)
    .padding()
}
