//
//  ProductsViewModel.swift
//  FakeProducts
//
//  Created by Manyuchi, Carrington C on 2025/08/03.
//

import Foundation

class ProductsViewModel: ObservableObject {
    @Published var products: [Product] = []
    @Published var error: Error?
    
    let urlString = "https://fakeapi.net/products"
    
    init() {
        loadData()
    }
}

extension ProductsViewModel {
    func fetchProducts() async throws {
        
        do {
            guard let url = URL(string: urlString) else { return }
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else { return }
            guard let productsResponse = try? JSONDecoder().decode([Product].self, from: data) else { return }
            self.products = productsResponse
            print(productsResponse)
        } catch {
            self.error = error
        }
    }
    
    func loadData() {
        Task(priority: .medium) {
            try await fetchProducts()
        }
    }
}
