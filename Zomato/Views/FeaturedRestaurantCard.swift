//
//  FeaturedRestaurantCard.swift
//  Zomato
//
//

import SwiftUI

struct FeaturedRestaurantCard: View {
    let restaurant: Restaurant
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: 18)
                    .fill(LinearGradient(
                        colors: [Color.red.opacity(0.85), Color.orange.opacity(0.9)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .frame(width: 220, height: 130)
                    .shadow(color: Color.red.opacity(0.3), radius: 16, x: 0, y: 10)
                if restaurant.isSystemImage {
                    Image(systemName: restaurant.imageName)
                        .font(.largeTitle)
                        .foregroundColor(.white.opacity(0.95))
                        .padding()
                } else {
                    Image(restaurant.imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 220, height: 130)
                        .clipped()
                        .cornerRadius(18)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Spacer()
                    Text(restaurant.name)
                        .font(.headline)
                        .foregroundColor(.white)
                    Text(restaurant.cuisine)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.9))
                    HStack(spacing: 8) {
                        Label(String(format: "%.1f", restaurant.rating), systemImage: "star.fill")
                            .font(.caption)
                            .foregroundColor(.yellow)
                        Text("\(restaurant.deliveryTimeMinutes)-\(restaurant.deliveryTimeMinutes + 10) mins")
                            .font(.caption2)
                            .foregroundColor(.white.opacity(0.9))
                        Text("₹\(restaurant.averagePriceForTwo) for two")
                            .font(.caption2.bold())
                            .foregroundColor(.white)
                    }
                    if let offer = restaurant.offerText {
                        Text(offer.uppercased())
                            .font(.caption2.bold())
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.white.opacity(0.15))
                            .cornerRadius(8)
                    }
                }
                .padding()
            }
        }
    }
}
