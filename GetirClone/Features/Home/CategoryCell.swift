//
//  CategoryCell.swift
//  GetirClone
//
//  Created by Nisa on 18.12.2026.
//

import SwiftUI

struct CategoryCell: View {
    let category: Category
    
    var body: some View {
        VStack(spacing: 10){
            Text(category.icon)
                .font(.system(size: 34))
                    .frame(width: 72, height: 72)
                    .background(Color.brandPurple.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            
            Text(category.name)
                .font(.caption)
                .foregroundStyle(.primary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
    }
}

#Preview {
    CategoryCell(category: Category(id: 1, name: "İçecekler", icon: "🥤"))
    }
