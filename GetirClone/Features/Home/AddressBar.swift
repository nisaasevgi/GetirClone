//
//  AddressBar.swift
//  GetirClone
//
//  Created by Nisa on 28.12.2026.
//

import SwiftUI

struct AddressBar: View {
    let label: String
    let address: String
    let deliveryTime: String
    
    var body: some View {
        HStack(spacing: 0){
            HStack(spacing: 4){
                Text("\(label),")
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.brandPurple)
                Text(address)
                    .lineLimit(1)
                Spacer(minLength:4)
                Image(systemName: "chevron.down")
                    .foregroundStyle(Color.brandPurple)
            }
            .font(.subheadline)
            .padding(.horizontal)
            .frame(maxHeight: .infinity)
            .background(.background)
            
            VStack(spacing: 0){
                Text("TVS")
                    .font(.caption2.weight(.bold))
                Text(deliveryTime)
                    .font(.headline)
            }
            .foregroundStyle(Color.brandPurple)
            .padding(.horizontal, 15)
            .frame(maxHeight: .infinity)
            .background(Color.brandYellow)
        }
        .frame(height: 56)
        .shadow(color: .black.opacity(0.1), radius: 5, y:2)
    }
}

#Preview {
    AddressBar(label: "yurt", address: "Ankara", deliveryTime: "10-15 dk")
}
