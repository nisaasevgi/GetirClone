//
//  CartView.swift
//  GetirClone
//
//  Created by Nisa on 21.12.2026.
//

import SwiftUI

struct CartView: View {
    @Environment(CartStore.self) private var cart
    @Environment(OrderStore.self) private var orders
    @Environment(\.dismiss) private var dismiss
    @State private var isClearConfirmPresented = false

    var body: some View {
        NavigationStack {
            Group{
                if cart.items.isEmpty {
                    emptyState
                } else {
                    cartList
                }
            }
            .navigationTitle("Sepet")
            .brandNavigationBar()
            .toolbar {
                ToolbarItem(placement: .topBarLeading){
                    Button("Kapat"){
                        dismiss()
                    }
                }
                if !cart.items.isEmpty {
                    ToolbarItem(placement: .topBarTrailing){
                        Button{
                            isClearConfirmPresented = true
                        } label: {
                            Image(systemName: "trash")
                        }
                    }
                }
            }
            .confirmationDialog(
                "Sepet boşaltılsın mı?",
                isPresented: $isClearConfirmPresented,
                titleVisibility: .visible
            ) {
                Button("Sepeti boşalt", role: .destructive){
                    cart.removeAll()
                }
            }
        }
        .tint(.white)
    }
    
            private var cartList: some View{
                List(cart.items) { item in
                    CartRow(
                        item: item,
                        canAdd: cart.canAdd(item.product),
                        onAdd: { cart.add(item.product)},
                        onRemove: {cart.remove(item.product)}
                    )
                }
                .listStyle(.grouped)
                .safeAreaInset(edge: .bottom) {
                    checkoutSection
                }
                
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
            Button {
                orders.placeOrder(from: cart)
                dismiss()
            }
            label: {
                Text("Siparişi ver")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.brandPurple)
                    .clipShape(RoundedRectangle(cornerRadius: 28))
                    
            }
        }
        .padding()
        .background(.background)
    }
    
    private var emptyState: some View{
        ContentUnavailableView{
            Label("Sepetin boş", systemImage: "cart")
            
        }description: {
            Text("Ürün eklendikçe burada görünücek.")
        } actions: {
            Button("Alışverişe başla"){
                dismiss()
            }
            .buttonStyle(.borderedProminent)
            .tint(Color.brandPurple)
        }
    }
}
#Preview("Dolu sepet") {
    let cart = CartStore()
    cart.add(Product(id: 7, name: "Çikolata",unit:"80 g", price: 35, categoryId: 2, stock: 10, icon: "🍫"))
    cart.add(Product(id: 17, name: "Muz",unit: "1 kg", price: 75, categoryId: 4, stock: 10, icon: "🍌"))
    return CartView()
        .environment(cart)
        .environment(OrderStore())
}

#Preview("Boş sepet") {
    CartView()
        .environment(CartStore())
        .environment(OrderStore())
}
