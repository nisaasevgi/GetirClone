//
//  OrderTrackingView.swift
//  GetirClone
//
//  Created by Nisa on 28.12.2026.
//

import SwiftUI

struct OrderTrackingView: View {
    @Environment(OrderStore.self) private var orders
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack{
            Group{
                if let order = orders.currentOrder {
                    tracking(for: order)
                } else {
                    ContentUnavailableView("Aktif sipariş yok", systemImage: "bag")
                }
            }
            .navigationTitle("Sipariş Takibi")
            .brandNavigationBar()
            .toolbar{
                ToolbarItem(placement: .topBarLeading){
                    Button("Kapat") {dismiss() }
                }
            }
        }
        .tint(.white)
        .onChange(of: orders.currentOrder == nil){ _, isEmpty in
            if isEmpty {
                dismiss()
            }
        }
        
    }
    private func tracking(for order: Order) -> some View {
        VStack(alignment: .leading, spacing: 0){
            ForEach(OrderStatus.allCases, id: \.self){ step in
                StatusRow(step: step, current: order.status)
            }
            Spacer()
            
            HStack{
                Text("Toplam")
                    .foregroundStyle(.secondary)
                Spacer()
                Text(order.totalPrice, format: .currency(code: "TRY"))
                    .font(.headline)
            }
        }
        .padding(20)
        .animation(.snappy, value: order.status)
    }
}

#Preview {
    let cart = CartStore()
    cart.add(Product(id: 7, name: "Çikolata",unit: "80 g", price: 35, categoryId: 2, stock: 10, icon: "🍫"))
    let orders = OrderStore()
    orders.placeOrder(from: cart)
    return OrderTrackingView()
        .environment(orders)
}
