//
//  CartItemRowView.swift
//  Zomato
//
//

import SwiftUI

struct CartItemRowView: View {
    let cartItem: CartItem
    let increment: () -> Void
    let decrement: () -> Void
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(cartItem.menuItem.name)
                    .font(.subheadline.bold())
                Text("₹\(Int(cartItem.menuItem.price)) each")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            HStack(spacing: 8) {
                Button(action: decrement) {
                    Image(systemName: "minus.circle.fill")
                        .foregroundColor(.secondary)
                        .font(.title3)
                }
                Text("\(cartItem.quantity)")
                    .font(.subheadline.monospacedDigit())
                    .frame(minWidth: 24)
                Button(action: increment) {
                    Image(systemName: "plus.circle.fill")
                        .foregroundColor(.red)
                        .font(.title3)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

