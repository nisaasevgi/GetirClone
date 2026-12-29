//
//  HomeView.swift
//  GetirClone
//
//  Created by Nisa on 17.12.2026.
//

import SwiftUI

struct HomeView: View {
    @State private var viewModel = HomeViewModel()
    @Environment(CartStore.self) private var cart
    @Environment(OrderStore.self) private var orders
    @State private var isCartPresented = false
    @State private var isTrackingPresented = false
    
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count:3)
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                        Text("Kategoriler")
                        .font(.title3)

                LazyVGrid(columns: columns, spacing: 10) {
                    ForEach(viewModel.categories){ category in
                        NavigationLink(value: category){
                            CategoryCell(
                                category: category,
                                productCount: viewModel.productCount(for: category)
                            )
                        }
                        .buttonStyle(.plain)
                        
                    }
                }
                }
                .padding()
            }
            .safeAreaInset(edge: .top, spacing: 0) {
                AddressBar(label: "ev", address: "Ankara", deliveryTime: "10-15 dk")
            }
            .navigationTitle("Kategoriler")
            .brandNavigationBar()
            .toolbar {
                ToolbarItem(placement: .principal){//tam ortada
                    Text("Market")
                        .font(.title2.weight(.heavy))
                        .foregroundStyle(Color.brandYellow)
                }
            }
            .navigationDestination(for: Category.self) { category in
                ProductListView(category: category)
            }
            .overlay {
                if let message = viewModel.errorMessage {
                    Text(message)
                        .foregroundStyle(.red)
                }
            }
            .onAppear {
                viewModel.load()
            }
        }
        .tint(.white)
        .safeAreaInset(edge: .bottom){
            VStack(spacing: 10){
                if let order = orders.currentOrder {
                    Button {
                        isTrackingPresented = true
                    } label: {
                        OrderBanner(order: order)
                    }
                    .buttonStyle(.plain)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
                if cart.totalCount > 0 {
                    Button{
                        isCartPresented = true
                    } label: {
                        CartBar(count: cart.totalCount, total: cart.totalPrice)
                        
                    }
                    .buttonStyle(.plain)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            
        }
        .animation(.snappy, value: cart.totalCount > 0)
        .animation(.snappy, value: orders.currentOrder?.id)
        .sheet(isPresented: $isCartPresented){
            CartView()
        }
        .sheet(isPresented: $isTrackingPresented) {OrderTrackingView()}
    }
}
#Preview {
    HomeView()
        .environment(CartStore())
        .environment(OrderStore())
}
