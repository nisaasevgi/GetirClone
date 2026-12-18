//
//  HomeView.swift
//  GetirClone
//
//  Created by Nisa on 17.12.2026.
//

import SwiftUI

struct HomeView: View {
    @State private var viewModel = HomeViewModel()
    
    private let columns = [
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
    }
}
#Preview {
    HomeView()
        .environment(CartStore())
}
