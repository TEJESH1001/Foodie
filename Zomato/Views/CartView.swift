//
//  CartView.swift
//  Zomato
//
//

import SwiftUI

// MARK: - Cart View

struct CartView: View {
    @EnvironmentObject private var appViewModel: AppViewModel
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    colors: [Color.red.opacity(0.06), Color.orange.opacity(0.03)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                VStack {
                    if appViewModel.cartItems.isEmpty {
                        Spacer()
                        Text("Your cart is empty.")
                            .foregroundColor(.secondary)
                            .transition(.opacity.combined(with: .scale))
                        Spacer()
                    } else {
                        List {
                            if let restaurant = appViewModel.currentCartRestaurant {
                                Section(header: Text(restaurant.name)) {
                                    ForEach(appViewModel.cartItems) { item in
                                        CartItemRowView(
                                            cartItem: item,
                                            increment: { appViewModel.incrementCartItem(item) },
                                            decrement: { appViewModel.decrementCartItem(item) }
                                        )
                                    }
                                }
                            }
                        }
                        .listStyle(.insetGrouped)
                        .scrollContentBackground(.hidden)
                        .listRowBackground(Color.clear)
                        
                        VStack(spacing: 12) {
                            HStack {
                                Text("Total")
                                    .font(.headline)
                                Spacer()
                                Text("₹\(Int(appViewModel.cartTotal))")
                                    .font(.headline.bold())
                            }
                            
                            Button {
                                Task {
                                    await appViewModel.placeOrder()
                                }
                            } label: {
                                Text("Place Order")
                                    .fontWeight(.semibold)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(
                                        LinearGradient(
                                            colors: [Color.red, Color.orange],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .foregroundColor(.white)
                                    .cornerRadius(14)
                                    .shadow(color: Color.red.opacity(0.3), radius: 10, x: 0, y: 6)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Cart")
        }
    }
}

