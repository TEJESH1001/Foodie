//
//  AppViewModel.swift
//  Zomato
//
//

import Foundation

// MARK: - App View Model

final class AppViewModel: ObservableObject {
    // Global state
    @Published var user: User?
    @Published var restaurants: [Restaurant] = []
    @Published var searchQuery: String = ""
    @Published var isLoadingRestaurants = false
    @Published var restaurantError: String?

    @Published var cartItems: [CartItem] = []
    @Published var currentOrder: Order?

    @Published var isLoggingIn = false
    @Published var authError: String?

    // Mock services
    private let authService: AuthServicing
    private let restaurantService: RestaurantServicing
    private let orderService: OrderServicing

    private var orderProgressTask: Task<Void, Never>?

    init(
        authService: AuthServicing = MockAuthService(),
        restaurantService: RestaurantServicing = MockRestaurantService(),
        orderService: OrderServicing = MockOrderService()
    ) {
        self.authService = authService
        self.restaurantService = restaurantService
        self.orderService = orderService

        Task {
            await loadRestaurants()
        }
    }

    // MARK: - Auth

    @MainActor
    func login(email: String, password: String) async {
        isLoggingIn = true
        authError = nil
        do {
            let user = try await authService.login(email: email, password: password)
            self.user = user
        } catch {
            authError = "Failed to login. Please check your details."
        }
        isLoggingIn = false
    }

    func logout() {
        user = nil
        cartItems = []
        currentOrder = nil
        orderProgressTask?.cancel()
        orderProgressTask = nil
    }

    // MARK: - Restaurants

    @MainActor
    func loadRestaurants() async {
        isLoadingRestaurants = true
        restaurantError = nil
        do {
            let result = try await restaurantService.fetchRestaurants(query: searchQuery)
            restaurants = result
        } catch {
            restaurantError = "Unable to load restaurants."
        }
        isLoadingRestaurants = false
    }

    func updateSearchQuery(_ query: String) {
        searchQuery = query
        Task {
            await loadRestaurants()
        }
    }

    // MARK: - Cart

    var cartTotal: Double {
        cartItems.reduce(0) { $0 + ($1.menuItem.price * Double($1.quantity)) }
    }

    var currentCartRestaurant: Restaurant? {
        cartItems.first?.restaurant
    }

    func addToCart(_ item: MenuItem, from restaurant: Restaurant) {
        // Ensure cart only has items from one restaurant in this simple demo
        if let existingRestaurant = currentCartRestaurant, existingRestaurant.id != restaurant.id {
            cartItems = []
        }

        if let index = cartItems.firstIndex(where: { $0.menuItem.id == item.id }) {
            cartItems[index].quantity += 1
        } else {
            let cartItem = CartItem(menuItem: item, quantity: 1, restaurant: restaurant)
            cartItems.append(cartItem)
        }
    }

    func incrementCartItem(_ cartItem: CartItem) {
        guard let index = cartItems.firstIndex(where: { $0.id == cartItem.id }) else { return }
        cartItems[index].quantity += 1
    }

    func decrementCartItem(_ cartItem: CartItem) {
        guard let index = cartItems.firstIndex(where: { $0.id == cartItem.id }) else { return }
        if cartItems[index].quantity > 1 {
            cartItems[index].quantity -= 1
        } else {
            cartItems.remove(at: index)
        }
    }

    func clearCart() {
        cartItems = []
    }

    // MARK: - Orders

    @MainActor
    func placeOrder() async {
        guard let restaurant = currentCartRestaurant, !cartItems.isEmpty else { return }

        do {
            let order = try await orderService.placeOrder(restaurant: restaurant, items: cartItems)
            currentOrder = order
            clearCart()
            startOrderProgressSimulation()
        } catch {
            // In a real app, expose an error to the UI
        }
    }

    private func startOrderProgressSimulation() {
        orderProgressTask?.cancel()
        orderProgressTask = Task { [weak self] in
            guard let self else { return }
            var statuses = OrderStatus.allCases
            // Skip the first one since the order starts as .received
            statuses.removeFirst()

            for status in statuses {
                try? await Task.sleep(nanoseconds: 8 * 1_000_000_000) // 8 seconds between updates
                await MainActor.run {
                    guard var order = self.currentOrder else { return }
                    order.status = status
                    self.currentOrder = order
                }
            }
        }
    }
}

// MARK: - Mock Data

enum MockData {
    static let menuBurgers: [MenuItem] = [
        MenuItem(
            id: UUID(),
            name: "Classic Cheeseburger",
            description: "Juicy beef patty, cheddar, lettuce, tomato, house sauce.",
            price: 249,
            isVeg: false
        ),
        MenuItem(
            id: UUID(),
            name: "Paneer Tikka Burger",
            description: "Spicy paneer patty, mint mayo, crunchy slaw.",
            price: 219,
            isVeg: true
        ),
        MenuItem(
            id: UUID(),
            name: "Loaded Fries",
            description: "Crispy fries with cheese sauce and jalapeños.",
            price: 149,
            isVeg: true
        )
    ]

    static let menuIndian: [MenuItem] = [
        MenuItem(
            id: UUID(),
            name: "Butter Chicken",
            description: "Creamy tomato gravy, tender chicken, served with naan.",
            price: 299,
            isVeg: false
        ),
        MenuItem(
            id: UUID(),
            name: "Paneer Butter Masala",
            description: "Rich cashew-tomato gravy with soft paneer cubes.",
            price: 259,
            isVeg: true
        ),
        MenuItem(
            id: UUID(),
            name: "Jeera Rice",
            description: "Fragrant basmati rice tempered with cumin.",
            price: 129,
            isVeg: true
        )
    ]

    static let menuPizza: [MenuItem] = [
        MenuItem(
            id: UUID(),
            name: "Margherita",
            description: "Classic cheese pizza with basil.",
            price: 199,
            isVeg: true
        ),
        MenuItem(
            id: UUID(),
            name: "Pepperoni Feast",
            description: "Loaded with spicy pepperoni and extra cheese.",
            price: 279,
            isVeg: false
        ),
        MenuItem(
            id: UUID(),
            name: "Farmhouse",
            description: "Onions, capsicum, tomato, mushrooms.",
            price: 259,
            isVeg: true
        )
    ]

    static let restaurants: [Restaurant] = [
        Restaurant(
            id: UUID(),
            name: "Burger Hub",
            cuisine: "Burgers, Fast Food",
            rating: 4.5,
            deliveryTimeMinutes: 30,
            distanceKm: 2.4,
            imageName: "mealView", isSystemImage: false,
            isFeatured: true,
            offerText: "₹150 OFF above ₹499",
            averagePriceForTwo: 400,
            menu: menuBurgers
        ),
        Restaurant(
            id: UUID(),
            name: "Spice of India",
            cuisine: "North Indian, Biryani",
            rating: 4.7,
            deliveryTimeMinutes: 35,
            distanceKm: 3.1,
            imageName: "wholeMealView", isSystemImage: false,
            isFeatured: true,
            offerText: "Flat 40% OFF on mains",
            averagePriceForTwo: 550,
            menu: menuIndian
        ),
        Restaurant(
            id: UUID(),
            name: "Pizza Stories",
            cuisine: "Pizza, Italian",
            rating: 4.3,
            deliveryTimeMinutes: 25,
            distanceKm: 1.8,
            imageName: "wholeMealView", isSystemImage: false,
            isFeatured: false,
            offerText: "Buy 1 Get 1 Free",
            averagePriceForTwo: 450,
            menu: menuPizza
        )
    ]
}
