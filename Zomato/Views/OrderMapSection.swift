//
//  OrderMapSection.swift
//  Zomato
//
//

import SwiftUI
import MapKit

// MARK: - Map-based live tracking (simulated)

struct OrderMapSection: View {
    let status: OrderStatus
    
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 12.9716, longitude: 77.5946),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    
    @State private var riderCoordinate = CLLocationCoordinate2D(latitude: 12.9716, longitude: 77.5946)
    @State private var progress: Double = 0.0
    @State private var timer: Timer?
    
    private static let startPoint = CLLocationCoordinate2D(latitude: 12.9716, longitude: 77.5946) // mock restaurant
    private static let endPoint = CLLocationCoordinate2D(latitude: 12.9352, longitude: 77.6245)   // mock user location
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            Map(coordinateRegion: $region, annotationItems: [riderAnnotation]) { annotation in
                MapAnnotation(coordinate: annotation.coordinate) {
                    ZStack {
                        Circle()
                            .fill(Color.red.opacity(0.2))
                            .frame(width: 40, height: 40)
                        Image(systemName: "bicycle.circle.fill")
                            .font(.title)
                            .foregroundColor(.red)
                    }
                    .shadow(color: Color.black.opacity(0.25), radius: 8, x: 0, y: 4)
                }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(status == .delivered ? "Delivered" : "Your rider is on the way")
                    .font(.headline)
                    .foregroundColor(.white)
                Text(status.rawValue)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding(10)
            .background(Color.black.opacity(0.55))
            .cornerRadius(10)
            .padding()
        }
        .onAppear {
            updateForStatus()
        }
        .onChange(of: status) { _ in
            updateForStatus()
        }
        .onDisappear {
            timer?.invalidate()
        }
    }
    
    private var riderAnnotation: RiderAnnotation {
        RiderAnnotation(coordinate: riderCoordinate)
    }
    
    private func updateForStatus() {
        timer?.invalidate()
        
        switch status {
        case .received, .preparing:
            riderCoordinate = Self.startPoint
            region.center = Self.startPoint
        case .outForDelivery:
            startRiderAnimation()
        case .delivered:
            riderCoordinate = Self.endPoint
            region.center = Self.endPoint
        }
    }
    
    private func startRiderAnimation() {
        progress = 0
        riderCoordinate = Self.startPoint
        region.center = Self.startPoint
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.5, repeats: true) { _ in
            guard progress < 1.0 else {
                self.progress = 1.0
                self.riderCoordinate = Self.endPoint
                self.region.center = Self.endPoint
                self.timer?.invalidate()
                return
            }
            
            progress += 0.15
            let lat = Self.startPoint.latitude + (Self.endPoint.latitude - Self.startPoint.latitude) * progress
            let lon = Self.startPoint.longitude + (Self.endPoint.longitude - Self.startPoint.longitude) * progress
            let newCoord = CLLocationCoordinate2D(latitude: lat, longitude: lon)
            
            withAnimation(.easeInOut(duration: 1.4)) {
                self.riderCoordinate = newCoord
                self.region.center = newCoord
            }
        }
    }
}

private struct RiderAnnotation: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
}
