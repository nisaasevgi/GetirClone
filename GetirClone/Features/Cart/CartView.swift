//
//  CartView.swift
//  GetirClone
//
//  Created by Nisa on 21.12.2026.
//

import SwiftUI

struct CartView: View {
    @Environment(CartStore.self) private var cart
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List(cart.items) { item in
                CartRow(
                    item: item,
                    canAdd: cart.canAdd(item.product),
                    onAdd: { cart.add(item.product)},
                    onRemove: {cart.remove(item.product)}
                )
            }
            .listStyle(.plain)
            .safeAreaInset(edge: .bottom) {
                checkoutSection
            }
                .navigationTitle("Sepet")
                .brandNavigationBar()
                .toolbar {
                    ToolbarItem(placement: .topBarLeading){
                        Button("Kapat"){
                            dismiss()
                        }
                    }
                }
        }
        .tint(.white)
    }
    private var checkoutSection: some View{
        VStack(spacing: 12){
            HStack{
                Text("Toplam")
                    .foregroundStyle(.secondary)
                Spacer()
                Text(cart.totalPrice, format: .currency(code: "TRY"))
                    .font(.headline)
                
            }
            Button {}
            label: {
                Text("Siparişi ver")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.brandPurple)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    
            }
        }
        .padding()
        .background(.background)
    }
}

#Preview {
    CartView()
        .environment(CartStore())
}
