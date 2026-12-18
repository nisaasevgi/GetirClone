//
//  ProductListView.swift
//  GetirClone
//
//  Created by Nisa on 17.12.2026.
//

import SwiftUI

struct ProductListView: View {
    @State private var viewModel: ProductListViewModel
    
    init(category: Category){
        self.viewModel = ProductListViewModel(category: category)
    }
    
    var body: some View {
        List(viewModel.products) { product in
            HStack(spacing: 10){
                Image(systemName: product.icon)
                    .foregroundStyle(.purple)
                    .frame(width:30)
                
                VStack(alignment: .leading, spacing: 5){
                    Text(product.name)
                    Text(product.price, format: .currency(code: "TRY"))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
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
    }
