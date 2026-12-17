//
//  ProductListViewModel.swift
//  GetirClone
//
//  Created by Nisa on 17.12.2026.
//

import Foundation
import Observation

@Observable
final class ProductListViewModel {
    
    let category: Category
    var products: [Product] = []
    var errorMessage: String?
    
    private let service: ProductService
    
    init(category: Category, service: ProductService = ProductService()){
        self.category = category
        self.service = service
    }
    
    func load() {
        do {
            let catalog = try service.loadCatalog()
            products = catalog.products.filter { $0.categoryId == category.id }
        } catch {
            errorMessage = "Ürünler yüklenemedi"
        }
    }
}
