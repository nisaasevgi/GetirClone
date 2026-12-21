//
//  CartBar.swift
//  GetirClone
//
//  Created by Nisa on 21.12.2026.
//

import SwiftUI

struct CartBar: View {
    let count: Int
    let total: Double
    
    var body: some View {
        HStack {
            Image(systemName: "cart.fill")
            Text("Sepet (\(count))")
            Spacer()
            Text(total, format: .currency(code: "TRY"))
        }
        .font(.headline)
        .foregroundStyle(.white)
        .padding()
        .background(Color.brandPurple)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .padding(.horizontal)
        .padding(.bottom, 8)
    }
}

#Preview {
    CartBar(count: 3, total: 82.5)
}
