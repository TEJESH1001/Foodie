//
//  User.swift
//  Zomato
//
//

import SwiftUI

// MARK: - Domain Models (local to app target)

struct User: Identifiable, Equatable {
    let id: UUID
    var name: String
    var email: String
}

struct MenuItem: Identifiable, Equatable {
    let id: UUID
    let name: String
    let description: String
    let price: Double
    let isVeg: Bool
}

struct Restaurant: Identifiable, Equatable {
    let id: UUID
    let name: String
    let cuisine: String
    let rating: Double
    let deliveryTimeMinutes: Int
    let distanceKm: Double
    let imageName: String
    let isSystemImage: Bool
    let isFeatured: Bool
    let offerText: String?
    let averagePriceForTwo: Int
    let menu: [MenuItem]
}

struct CartItem: Identifiable, Equatable {
    let id = UUID()
    let menuItem: MenuItem
    var quantity: Int
    let restaurant: Restaurant
}

enum OrderStatus: String, CaseIterable {
    case received = "Order received"
    case preparing = "Preparing your food"
    case outForDelivery = "Out for delivery"
    case delivered = "Delivered"
}

struct Order: Identifiable, Equatable {
    let id = UUID()
    let restaurant: Restaurant
    let items: [CartItem]
    var status: OrderStatus
    let placedAt: Date

    var total: Double {
        items.reduce(0) { $0 + ($1.menuItem.price * Double($1.quantity)) }
    }
}
