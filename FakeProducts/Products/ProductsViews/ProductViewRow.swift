//
//  ProductViewRow.swift
//  FakeProducts
//
//  Created by Manyuchi, Carrington C on 2025/08/03.
//

import SwiftUI

struct ProductViewRow: View {
    let product: Product
    
    var body: some View {
        
        HStack {
            // image
            AsyncImage(url: product.imageURL) { image in
                image
                    .resizable()
                    .frame(width: 100, height: 100)
                    .scaledToFill()
                    .clipShape(Circle())
                    .overlay(Circle().stroke(style: StrokeStyle(lineWidth: 4)))
            } placeholder: {
                Circle()
                    .frame(width: 100, height: 100)
                    .background(Color(.systemGray5))
            }
            
            VStack(alignment: .leading) {
                Text(product.title)
                Text(product.price, format: .currency(code: "ZAR"))
                Text("brand: \(product.brand)")
            }
            .padding(.leading)
        }
    }
}

#Preview {
    ProductViewRow(product: Product(id: 1, title: "Test", price: 100, description: "", category: "", brand: "", image: ""))
}
