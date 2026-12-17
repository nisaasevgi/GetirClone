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
        } catch {
            errorMessage = "Kategoriler yüklenmedi."
        }
    }
}
