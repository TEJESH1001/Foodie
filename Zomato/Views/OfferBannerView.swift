//
//  OfferBannerView.swift
//  Zomato
//
//

import SwiftUI

struct OfferBannerView: View {
    let text: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "tag.fill")
                .foregroundColor(.white)
            VStack(alignment: .leading, spacing: 4) {
                Text("Special offer")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.9))
                Text(text)
                    .font(.subheadline.bold())
                    .foregroundColor(.white)
            }
            Spacer()
        }
        .padding()
        .background(
            LinearGradient(
                colors: [Color.pink.opacity(0.9), Color.red.opacity(0.9)],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
        .cornerRadius(18)
        .shadow(color: Color.red.opacity(0.25), radius: 12, x: 0, y: 6)
    }
}
