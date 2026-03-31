//
//  OrderTrackingView.swift
//  Zomato
//
//

import SwiftUI

// MARK: - Order Tracking

struct OrderTrackingView: View {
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
                
                Group {
                    if let order = appViewModel.currentOrder {
                        ScrollView {
                            VStack(alignment: .leading, spacing: 24) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Tracking your order")
                                        .font(.title2.bold())
                                    Text(order.restaurant.name)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                
                                OrderMapSection(status: order.status)
                                    .frame(height: 260)
                                    .clipShape(RoundedRectangle(cornerRadius: 18))
                                    .shadow(color: Color.black.opacity(0.25), radius: 16, x: 0, y: 8)
                                
                                OrderStatusTimeline(currentStatus: order.status)
                                
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("Order summary")
                                        .font(.headline)
                                    ForEach(order.items) { item in
                                        HStack {
                                            Text("\(item.quantity)x \(item.menuItem.name)")
                                            Spacer()
                                            Text("₹\(Int(item.menuItem.price * Double(item.quantity)))")
                                        }
                                        .font(.subheadline)
                                    }
                                    
                                    HStack {
                                        Text("Total")
                                            .font(.headline)
                                        Spacer()
                                        Text("₹\(Int(order.total))")
                                            .font(.headline.bold())
                                    }
                                    .padding(.top, 4)
                                }
                            }
                            .padding()
                            .transition(.opacity.combined(with: .move(edge: .bottom)))
                        }
                    } else {
                        VStack {
                            Spacer()
                            Text("You don't have any active orders.")
                                .foregroundColor(.secondary)
                                .transition(.opacity)
                            Spacer()
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Order tracking")
        }
    }
}
