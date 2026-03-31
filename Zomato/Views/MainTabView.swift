//
//  MainTabView.swift
//  Zomato
//
//

import SwiftUI

// MARK: - Main Tab View

struct MainTabView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.red.opacity(0.7), Color.orange.opacity(0.3)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            TabView {
                RestaurantListView()
                    .tabItem {
                        Label("Home", systemImage: "house.fill")
                    }

                CartView()
                    .tabItem {
                        Label("Cart", systemImage: "cart.fill")
                    }

                OrderTrackingView()
                    .tabItem {
                        Label("Orders", systemImage: "bicycle.circle.fill")
                    }
            }
            .tint(.red)
        }
    }
}
