//
//  OrderStatusTimeline.swift
//  Zomato
//
//

import SwiftUI

struct OrderStatusTimeline: View {
    let currentStatus: OrderStatus
    
    private var steps: [OrderStatus] {
        OrderStatus.allCases
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            ForEach(Array(steps.enumerated()), id: \.offset) { index, status in
                HStack(alignment: .top, spacing: 12) {
                    VStack {
                        Image(systemName: iconName(for: status))
                            .foregroundColor(color(for: status))
                            .font(.headline)
                        
                        if index < steps.count - 1 {
                            Rectangle()
                                .fill(color(for: status).opacity(0.4))
                                .frame(width: 2)
                                .frame(maxHeight: .infinity)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(status.rawValue)
                            .font(.subheadline.bold())
                            .foregroundColor(color(for: status))
                        if status == currentStatus {
                            Text("Happening now")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
        }
    }
    
    private func color(for status: OrderStatus) -> Color {
        let all = steps
        guard let currentIndex = all.firstIndex(of: currentStatus),
              let statusIndex = all.firstIndex(of: status) else {
            return .secondary
        }
        if statusIndex < currentIndex {
            return .green
        } else if statusIndex == currentIndex {
            return .orange
        } else {
            return .secondary
        }
    }
    
    private func iconName(for status: OrderStatus) -> String {
        switch status {
        case .received: return "checkmark.circle.fill"
        case .preparing: return "flame.fill"
        case .outForDelivery: return "bicycle.circle.fill"
        case .delivered: return "house.fill"
        }
    }
}
