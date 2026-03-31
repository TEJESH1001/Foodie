//
//  AuthServicing.swift
//  Zomato
//
//

import Foundation

// MARK: - Protocols

protocol AuthServicing {
    func login(email: String, password: String) async throws -> User
}

protocol RestaurantServicing {
    func fetchRestaurants(query: String) async throws -> [Restaurant]
}

protocol OrderServicing {
    func placeOrder(restaurant: Restaurant, items: [CartItem]) async throws -> Order
}

// MARK: - Mock Implementations

struct MockAuthService: AuthServicing {
    func login(email: String, password: String) async throws -> User {
        try await Task.sleep(nanoseconds: 1_000_000_000)
        return User(id: UUID(), name: "Test User", email: email)
    }
}

struct MockRestaurantService: RestaurantServicing {
    func fetchRestaurants(query: String) async throws -> [Restaurant] {
        try await Task.sleep(nanoseconds: 500_000_000)

        if query.isEmpty {
            return MockData.restaurants
        }

        return MockData.restaurants.filter {
            $0.name.lowercased().contains(query.lowercased())
        }
    }
}

struct MockOrderService: OrderServicing {
    func placeOrder(restaurant: Restaurant, items: [CartItem]) async throws -> Order {
        try await Task.sleep(nanoseconds: 1_000_000_000)

        return Order(
            restaurant: restaurant,
            items: items,
            status: .received,
            placedAt: Date()
        )
    }
}
