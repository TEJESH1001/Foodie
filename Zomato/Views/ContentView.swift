//
//  ContentView.swift
//  Foodie
//
//

import SwiftUI

// MARK: - Root App View (MVVM)

struct ContentView: View {
    @StateObject private var appViewModel = AppViewModel()

    var body: some View {
        Group {
            if appViewModel.user == nil {
                AuthView()
                    .environmentObject(appViewModel)
            } else {
                MainTabView()
                    .environmentObject(appViewModel)
            }
        }
    }
}
