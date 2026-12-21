//
//  ProductListView.swift
//  GetirClone
//
//  Created by Nisa on 17.12.2026.
//

import SwiftUI

struct ProductListView: View {
    @State private var viewModel: ProductListViewModel
    @Environment(CartStore.self) private var cart
    
    
    private let columns = [
        GridItem(.flexible(), spacing: 15),
        GridItem(.flexible(), spacing: 15)
    ]
    
    init(category: Category){
        self.viewModel = ProductListViewModel(category: category)
    }
    
    
    var body: some View {
        ScrollView{
            LazyVGrid(columns: columns, spacing: 15) {
                ForEach(viewModel.products) { product in
                    
                    ProductCell(
                        product: product,
                        quantity: cart.quantity(of: product),
                        canAdd: cart.canAdd(product),
                        onAdd: {cart.add(product)},
                        onRemove: {cart.remove(product)}
                    )
                }
                .padding()
            }
            .navigationTitle(viewModel.category.name)
            .brandNavigationBar()
            .overlay{
                if let message = viewModel.errorMessage {
                    Text(message)
                        .foregroundStyle(.red)
                }
            }
            .onAppear{
                viewModel.load()
            }
        }
    }
    
    #Preview {
        NavigationStack {
            ProductListView(category: Category(id: 1, name: "İçecekler", icon: "cup.and.saucer.fill"))
        }
        .environment(CartStore())
    }
}
