//
//  AirView.swift
//  Zomato
//
//  Created by Gaddam, Nagatejesh on 31/03/26.
//

import Foundation
import SwiftUI
struct AirModel: Identifiable {
    let id: UUID
    var flightNumber: String
    var code: Int32
    var regionCode: String
    var departure: String
    var arrival: String
}

let flights: [AirModel] = [
    AirModel(id: UUID(), flightNumber: "AI123", code: 123, regionCode: "IND", departure: "PUNE", arrival: "MUMBAI"),
    AirModel(id: UUID(), flightNumber: "AI124", code: 124, regionCode: "IND", departure: "PUNE", arrival: "MUMBAI"),
    AirModel(id: UUID(), flightNumber: "LH1782", code: 7832, regionCode: "D-AISP", departure: "Munich", arrival: "Athens")
    
    ]
struct AirView: View {
    init() {
        let appearance = UINavigationBarAppearance()
        appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
    }
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                ScrollView {
                    LazyVStack {
                        ForEach(flights) { flight in
                            VStack {
                                HStack {
                                    HStack {
                                        Image(systemName: "bird.fill")
                                            .resizable()
                                            .frame(width: 30, height: 30)
                                            .scaledToFit()
                                            .foregroundColor(Color.white)
                                            .background(Color.orange)
                                            .clipShape(Circle())
                                        Text("\(flight.flightNumber)")
                                            .font(.system(size: 15))
                                            .foregroundColor(Color.white)
                                    }
                                    Spacer()
                                    HStack {
                                        Text("\(flight.code)")
                                            .frame(width: 50, height: 13)
                                            .padding(5)
                                            .foregroundColor(Color.white)
                                            .background(Color.gray.opacity(0.155))
                                            .cornerRadius(12)
                                        Text("\(flight.regionCode)")
                                            .frame(width: 50, height: 13)
                                            .padding(5)
                                            .foregroundColor(Color.white)
                                            .background(Color.gray.opacity(0.155))
                                            .cornerRadius(12)                                    }
                                }
                                Spacer()
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text("\(flight.departure)")
                                            .font(.system(size: 12))
                                            .foregroundColor(Color.white)
                                        Text("\(flight.departure)")
                                            .font(.system(size: 28, weight: .bold))
                                            .foregroundColor(Color.white)
                                    }
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(LinearGradient(colors: [.red, .orange], startPoint: .leading, endPoint: .trailing))
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 2)
                                        VStack(alignment: .leading) {
                                        Text("\(flight.arrival)")
                                            .foregroundColor(Color.white)
                                            .font(.system(size: 12))
                                            .foregroundColor(Color.white)
                                        Text("\(flight.arrival)")
                                            .foregroundColor(Color.white)
                                            .font(.system(size: 28, weight: .bold))
                                            .foregroundColor(Color.white)
                                    }
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: 120)
                            .padding()
                            .background(Color.gray.opacity(0.15))
                            .cornerRadius(15)
                        }
                    }
                    .padding(.horizontal, 15)
                }
                .navigationBarTitle("Flights")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {}) {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(Color.white)
                                .font(.headline)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    AirView()
}
