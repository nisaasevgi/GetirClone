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
            Text("Sepette \(cart.totalCount) ürün var")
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
}

#Preview {
    CartView()
        .environment(CartStore())
}
