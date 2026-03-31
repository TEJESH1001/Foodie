//
//  RestaurantHeroHeader.swift
//  Zomato
//
//

import SwiftUI

struct RestaurantHeroHeader: View {
    let restaurant: Restaurant
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        colors: [Color.red.opacity(0.9), Color.orange.opacity(0.8)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(height: 190)
                .shadow(color: Color.red.opacity(0.35), radius: 18, x: 0, y: 10)
            
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(restaurant.name)
                        .font(.title2.bold())
                        .foregroundColor(.white)
                    Text(restaurant.cuisine)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                    
                    HStack(spacing: 10) {
                        Label(String(format: "%.1f", restaurant.rating), systemImage: "star.fill")
                            .font(.caption)
                            .foregroundColor(.yellow)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.black.opacity(0.25))
                            .cornerRadius(10)
                        Text("\(restaurant.deliveryTimeMinutes)-\(restaurant.deliveryTimeMinutes + 10) mins")
                            .font(.caption2)
                            .foregroundColor(.white)
                        Text(String(format: "%.1f km away", restaurant.distanceKm))
                            .font(.caption2)
                            .foregroundColor(.white.opacity(0.9))
                    }
                    
                    Text("₹\(restaurant.averagePriceForTwo) for two")
                        .font(.caption.bold())
                        .foregroundColor(.white.opacity(0.9))
                        .padding(.top, 2)
                }
                
                Spacer()
                if restaurant.isSystemImage {
                    Image(systemName: restaurant.imageName)
                        .font(.system(size: 44))
                        .foregroundColor(.white.opacity(0.95))
                        .padding(.bottom, 12)
                } else {
                    Image(restaurant.imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .padding(.bottom, 12)
                }
            }
            .padding()
        }
    }
}

