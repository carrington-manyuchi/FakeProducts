//
//  ProductsViewModel.swift
//  FakeProducts
//
//  Created by Manyuchi, Carrington C on 2025/08/03.
//

import Foundation

class ProductsViewModel: ObservableObject {
    @Published var products = [Product]()
    @Published var error: Error?
    
    let urlString = "https://fakeapi.net/products"
    
    init() {
        loadData()
    }
}

extension ProductsViewModel {
    @MainActor
    func fetchProducts() async throws {
        do {
            guard let url = URL(string: urlString) else {
               
                return
            }
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else {
                print("DEBUG: Invalid HTTP status code")
                return
            }
            guard let response = try? JSONDecoder().decode(Products.self, from: data) else {
                print("DEBUG: Invalid JSON format")
                return
            }
            print(response)
            self.products = response.data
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
