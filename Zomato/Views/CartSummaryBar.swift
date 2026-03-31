//
//  CartSummaryBar.swift
//  Zomato
//
//

import SwiftUI

struct CartSummaryBar: View {
    let total: Double
    let itemCount: Int
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("\(itemCount) item\(itemCount == 1 ? "" : "s") in cart")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text("₹\(Int(total))")
                    .font(.headline.bold())
            }
            Spacer()
            Image(systemName: "cart.fill")
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.ultraThinMaterial)
        .shadow(color: Color.black.opacity(0.2), radius: 12, x: 0, y: -4)
    }
}

