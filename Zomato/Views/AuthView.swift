//
//  AuthView.swift
//  Zomato
//
//

import SwiftUI

// MARK: - Auth View

struct AuthView: View {
    @EnvironmentObject private var appViewModel: AppViewModel

    @State private var email: String = ""
    @State private var password: String = ""

    var body: some View {
        NavigationStack {
            ZStack {
                Color.orange
                .ignoresSafeArea()

                VStack(spacing: 32) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Welcome to Foodie")
                            .font(.largeTitle.bold())
                            .foregroundColor(.white)
                            .transition(.opacity.combined(with: .slide))
                        Text("Sign in to discover great food around you.")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.9))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    VStack(spacing: 16) {
                        TextField("Email", text: $email)
                            .textContentType(.emailAddress)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .padding()
                            .background(Color.white.opacity(0.12))
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .strokeBorder(Color.white.opacity(0.25), lineWidth: 1)
                            )
                            .cornerRadius(14)
                            .foregroundColor(.white)

                        SecureField("Password", text: $password)
                            .textContentType(.password)
                            .padding()
                            .background(Color.white.opacity(0.12))
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .strokeBorder(Color.white.opacity(0.25), lineWidth: 1)
                            )
                            .cornerRadius(14)
                            .foregroundColor(.white)
                    }

                    if let error = appViewModel.authError {
                        Text(error)
                            .font(.footnote)
                            .foregroundColor(.yellow)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .transition(.opacity)
                    }

                    Button {
                        Task {
                            await appViewModel.login(email: email, password: password)
                        }
                    } label: {
                        HStack {
                            if appViewModel.isLoggingIn {
                                ProgressView()
                                    .tint(.white)
                            }
                            Text("Continue")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: (email.isEmpty || password.isEmpty)
                                ? [Color.gray.opacity(0.7), Color.gray]
                                : [Color.white, Color.white.opacity(0.9)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .foregroundColor((email.isEmpty || password.isEmpty) ? .white.opacity(0.9) : .red)
                        .cornerRadius(18)
                        .shadow(color: Color.black.opacity(0.25), radius: 12, x: 0, y: 8)
                        .scaleEffect(appViewModel.isLoggingIn ? 0.97 : 1)
                        .animation(.spring(response: 0.35, dampingFraction: 0.7), value: appViewModel.isLoggingIn)
                    }
                    .disabled(email.isEmpty || password.isEmpty || appViewModel.isLoggingIn)

                    Spacer()
                }
                .padding()
            }
            .navigationBarHidden(true)
        }
    }
}
