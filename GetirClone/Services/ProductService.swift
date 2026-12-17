//
//  ProductService.swift
//  GetirClone
//
//  Created by Nisa on 17.12.2026.
//

import Foundation

enum ProductServiceError: Error {
    case fileNotFound
    case decodingFailed
    
}

struct ProductService {
    func loadCatalog() throws -> Catalog {
        //Dosyanın yerini bulmam için
        guard let url = Bundle.main.url(forResource: "products", withExtension: "json")else {
            throw ProductServiceError.fileNotFound
        }
        //dosyanın içeriğini okumam için
        let data = try Data(contentsOf: url)
        
        //içeriği swift nesnelerine çevirmem için
        do {
            return try JSONDecoder().decode(Catalog.self, from: data)
        } catch {
            throw ProductServiceError.decodingFailed
        }
        
        
    }
    
}
