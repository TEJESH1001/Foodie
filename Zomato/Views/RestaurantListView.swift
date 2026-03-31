//
//  RestaurantListView.swift
//  Zomato
//
//

import SwiftUI

// MARK: - Restaurant List

struct RestaurantListView: View {
    @EnvironmentObject private var appViewModel: AppViewModel

    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    colors: [Color.red.opacity(0.06), Color.orange.opacity(0.02)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 0) {
                    searchBar

                    if appViewModel.isLoadingRestaurants {
                        Spacer()
                        ProgressView("Finding delicious food near you…")
                            .padding()
                        Spacer()
                    } else if let error = appViewModel.restaurantError {
                        Spacer()
                        Text(error)
                            .foregroundColor(.red)
                            .padding()
                        Spacer()
                    } else if appViewModel.restaurants.isEmpty {
                        Spacer()
                        Text("No restaurants match your search.")
                            .foregroundColor(.secondary)
                        Spacer()
                    } else {
                        ScrollView {
                            VStack(alignment: .leading, spacing: 16) {
                                if !appViewModel.restaurants.filter({ $0.isFeatured }).isEmpty {
                                    Text("Featured")
                                        .font(.headline)
                                        .padding(.horizontal)

                                    ScrollView(.horizontal, showsIndicators: false) {
                                        HStack(spacing: 16) {
                                            ForEach(appViewModel.restaurants.filter { $0.isFeatured }) { restaurant in
                                                NavigationLink(destination: RestaurantDetailView(restaurant: restaurant)) {
                                                    FeaturedRestaurantCard(restaurant: restaurant)
                                                }
                                            }
                                        }
                                        .padding(.horizontal)
                                    }
                                }

                                Text("All restaurants")
                                    .font(.headline)
                                    .padding(.horizontal)

                                LazyVStack(spacing: 0) {
                                    ForEach(appViewModel.restaurants) { restaurant in
                                        NavigationLink(destination: RestaurantDetailView(restaurant: restaurant)) {
                                            RestaurantRowView(restaurant: restaurant)
                                                .padding(.horizontal)
                                                .padding(.vertical, 6)
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }
                            .padding(.top, 8)
                        }
                    }
                }
            }
            .navigationTitle("Discover")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Logout") {
                        appViewModel.logout()
                    }
                }
            }
        }
    }

    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.secondary)
            TextField("Search for restaurants or dishes", text: Binding(
                get: { appViewModel.searchQuery },
                set: { appViewModel.updateSearchQuery($0) }
            ))
            .textFieldStyle(.plain)
        }
        .padding(10)
        .background(.ultraThinMaterial)
        .cornerRadius(14)
        .padding([.horizontal, .top])
        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
    }
}
