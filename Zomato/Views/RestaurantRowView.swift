//
//  RestaurantRowView.swift
//  Zomato
//
//

import SwiftUI

struct RestaurantRowView: View {
    let restaurant: Restaurant
    
    @State private var hasAppeared = false
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(LinearGradient(
                        colors: [Color.red.opacity(0.1), Color.orange.opacity(0.05)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .frame(width: 72, height: 72)
                if restaurant.isSystemImage {
                    Image(systemName: restaurant.imageName)
                        .font(.title2)
                        .foregroundColor(.red)
                } else {
                    Image(restaurant.imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 72, height: 72)
                        .clipped()
                        .cornerRadius(12)
                }
            }
            
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(restaurant.name)
                        .font(.headline)
                    if restaurant.isFeatured {
                        Text("PROMO")
                            .font(.caption2.bold())
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.orange.opacity(0.15))
                            .foregroundColor(.orange)
                            .cornerRadius(6)
                            .transition(.scale.combined(with: .opacity))
                    }
                }
                
                Text(restaurant.cuisine)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                if let offer = restaurant.offerText {
                    Text(offer)
                        .font(.caption2.bold())
                        .padding(.horizontal, 6)
                        .padding(.vertical, 3)
                        .background(Color.red.opacity(0.08))
                        .foregroundColor(.red)
                        .cornerRadius(6)
                    
                    HStack(spacing: 12) {
                        Label(String(format: "%.1f", restaurant.rating), systemImage: "star.fill")
                            .foregroundColor(.green)
                        Text("\(restaurant.deliveryTimeMinutes)-\(restaurant.deliveryTimeMinutes + 10) mins")
                        Text(String(format: "%.1f km", restaurant.distanceKm))
                        Text("₹\(restaurant.averagePriceForTwo) for two")
                    }
                    .font(.caption)
                    .foregroundColor(.secondary)
                }
            }
            .padding(.vertical, 12)
            .padding(.horizontal, 12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 18)
                    .fill(Color(.systemBackground))
                    .shadow(color: Color.black.opacity(0.08), radius: 10, x: 0, y: 6)
            )
            .opacity(hasAppeared ? 1 : 0)
            .offset(y: hasAppeared ? 0 : 12)
            .onAppear {
                withAnimation(.spring(response: 0.5, dampingFraction: 0.8).delay(0.03)) {
                    hasAppeared = true
                }
            }
        }
    }
}
