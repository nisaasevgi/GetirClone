//
//  ContentView.swift
//  GetirClone
//
//  Created by Nisa on 16.12.2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        Text("GetirClone")
            .onAppear {
                do {
                    let catalog = try ProductService().loadCatalog()
                    print("✅ \(catalog.categories.count) kategori, \(catalog.products.count) ürün yüklendi")
                } catch {
                    print("❌ Hata: \(error)")
                }
            }
    }
}

#Preview {
    ContentView()
}
