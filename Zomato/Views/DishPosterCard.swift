//
//  DishPosterCard.swift
//  Zomato
//
//

import SwiftUI

struct DishPosterCard: View {
    let item: MenuItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .bottomLeading) {
                RoundedRectangle(cornerRadius: 18)
                    .fill(
                        LinearGradient(
                            colors: [Color.orange.opacity(0.4), Color.red.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 160, height: 110)
                
                Image(systemName: item.isVeg ? "leaf.circle.fill" : "flame.circle.fill")
                    .font(.system(size: 32))
                    .foregroundColor(.white.opacity(0.95))
                    .padding(10)
            }
            
            Text(item.name)
                .font(.subheadline.bold())
            Text("₹\(Int(item.price))")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(width: 160, alignment: .leading)
        .foregroundColor(.primary)
    }
}
