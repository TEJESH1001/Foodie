//
//  RestaurantDetailView.swift
//  Zomato
//
//

import SwiftUI

// MARK: - Restaurant Detail

struct RestaurantDetailView: View {
    @EnvironmentObject private var appViewModel: AppViewModel
    
    let restaurant: Restaurant
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.red.opacity(0.06), Color.orange.opacity(0.03)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        RestaurantHeroHeader(restaurant: restaurant)
                        
                        if let offer = restaurant.offerText {
                            OfferBannerView(text: offer)
                        }
                        
                        if !restaurant.menu.isEmpty {
                            Text("Popular dishes")
                                .font(.headline)
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    ForEach(restaurant.menu) { item in
                                        DishPosterCard(item: item)
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                            
                            Text("Recommended for you")
                                .font(.headline)
                                .padding(.top, 4)
                            
                            VStack(spacing: 10) {
                                ForEach(restaurant.menu) { item in
                                    MenuItemRowView(item: item, onAdd: {
                                        appViewModel.addToCart(item, from: restaurant)
                                    })
                                }
                            }
                        }
                    }
                    .padding()
                }
                
                if let currentRestaurant = appViewModel.currentCartRestaurant, currentRestaurant.id == restaurant.id, !appViewModel.cartItems.isEmpty {
                    CartSummaryBar(total: appViewModel.cartTotal, itemCount: appViewModel.cartItems.count)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
        }
        .navigationTitle(restaurant.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
