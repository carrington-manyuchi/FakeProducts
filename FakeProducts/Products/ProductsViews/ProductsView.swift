//
//  ContentView.swift
//  FakeProducts
//
//  Created by Manyuchi, Carrington C on 2025/08/03.
//

import SwiftUI

struct ProductsView: View {
    @StateObject private var viewModel = ProductsViewModel()
    
    var body: some View {
        List {
            ForEach(viewModel.products) { product in
                ProductViewRow(product: product)
            }
        }
    }
}

#Preview {
    ProductsView()
}
