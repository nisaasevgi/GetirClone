//
//  OrderBanner.swift
//  GetirClone
//
//  Created by Nisa on 24.12.2026.
//

import SwiftUI

struct OrderBanner: View {
    let order: Order
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: order.status.icon)
            Text(order.status.title)
            Spacer()
            Text(order.totalPrice, format: .currency(code: "TRY"))
            
        }
        .font(.headline)
        .foregroundStyle(Color.brandPurple)
        .padding()
        .background(Color.brandYellow)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal)
        
    }
}

#Preview {
    OrderBanner(order: Order(items: [],totalPrice: 100))
}
