//
//  HomeView.swift
//  GetirClone
//
//  Created by Nisa on 17.12.2026.
//

import SwiftUI

struct HomeView: View {
    @State private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationStack {
            List(viewModel.categories){ category in
                HStack(spacing: 10) {
                    Image(systemName: category.icon)
                        .foregroundStyle(.purple)
                        .frame(width: 30)
                    Text(category.name)
                }
            }
            .navigationTitle("Kategoriler")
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
    }
}

#Preview {
    HomeView()
}
