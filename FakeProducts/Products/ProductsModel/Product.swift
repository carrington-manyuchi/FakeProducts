//
//  Product.swift
//  FakeProducts
//
//  Created by Manyuchi, Carrington C on 2025/08/03.
//

import Foundation

struct Products: Codable {
    let data: [Product]
}

struct Product: Codable, Identifiable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: String
    let brand: String
    let image: String
    
    var imageURL: URL? {
        return URL(string: image)
    }
}
