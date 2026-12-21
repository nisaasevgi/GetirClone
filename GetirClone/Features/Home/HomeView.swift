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
    @State private var isCartPresented = false
    
    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(viewModel.categories){ category in
                        NavigationLink(value: category){
                            CategoryCell(category: category)
                        }
                        .buttonStyle(.plain)
                        
                    }
                    
                }
                .padding()
            }
            .navigationTitle("Kategoriler")
            .brandNavigationBar()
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
        .animation(.snappy, value: cart.totalCount > 0)
        .sheet(isPresented: $isCartPresented){
            CartView()
        }
    }
}
#Preview {
    HomeView()
        .environment(CartStore())
}
