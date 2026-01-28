//
//  FlightMapView.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI
import MapKit

struct FlightMapView: View {
    let flight: Flight

    @State private var position: MapCameraPosition = .automatic

    var body: some View {
        Map(position: $position) {
            Marker(flight.origin, coordinate: flight.originCoordinate)
                .tint(.green)
            Marker(flight.destination, coordinate: flight.destinationCoordinate)
                .tint(.red)
            MapPolyline(coordinates: [flight.originCoordinate, flight.destinationCoordinate])
                .stroke(Color.afsPrimary, lineWidth: 3)
        }
        .mapStyle(.standard(elevation: .realistic))
        .mapControls {
            MapCompass()
            MapScaleView()
        }
    }
}

#Preview {
    FlightMapView(flight: MockData.flights[0])
        .frame(height: 300)
}
