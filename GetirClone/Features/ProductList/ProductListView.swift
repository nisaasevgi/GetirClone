//
//  ProductListView.swift
//  GetirClone
//
//  Created by Nisa on 17.12.2026.
//

import SwiftUI

struct ProductListView: View {
    @State private var viewModel: ProductListViewModel
    
    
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
                    ProductCell(product: product){
                        print("\(product.name) sepete eklenecek")
                    }
                }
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
    }
