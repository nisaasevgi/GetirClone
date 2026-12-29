//
//  HomeViewModel.swift
//  GetirClone
//
//  Created by Nisa on 17.12.2026.
//

import Foundation
import Observation

@Observable
final class HomeViewModel {
    
    //ekranın göstereceği veri
    var categories: [Category] = []
    var errorMessage: String?
    
    private var productCounts: [Int : Int] = [:]
    
    //veriyi getiren servis
    private let service: ProductService
    
    init(service: ProductService = ProductService()){
        self.service = service
    }
    
    //kategorileri yüklüyorum
    func load() {
        do {
            let catalog = try service.loadCatalog()
            categories = catalog.categories
            productCounts = Dictionary(grouping: catalog.products, by: { $0.categoryId })
                .mapValues{ $0.count }
        } catch {
            errorMessage = "Kategoriler yüklenmedi."
        }
    }
    
    func productCount(for category: Category) -> Int {
        productCounts[category.id] ?? 0
    }
}
