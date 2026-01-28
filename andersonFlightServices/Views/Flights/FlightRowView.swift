//
//  FlightRowView.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI
import MapKit

struct FlightRowView: View {
    let flight: Flight

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("\(flight.origin) → \(flight.destination)")
                    .font(.headline)
                    .foregroundStyle(Color.afsText)
                Spacer()
            }

            HStack {
                Text(flight.aircraft)
                    .font(.subheadline)
                    .foregroundStyle(Color.afsPrimary)
                Text("•")
                    .foregroundStyle(Color.afsSecondary)
                Text(flight.formattedDepartureDate)
                    .font(.subheadline)
                    .foregroundStyle(Color.afsSecondary)
            }

            HStack {
                Text("\(flight.formattedDepartureTime) → \(flight.formattedArrivalTime)")
                    .font(.subheadline)
                    .foregroundStyle(Color.afsSecondary)
                Text("•")
                    .foregroundStyle(Color.afsSecondary)
                Text(flight.duration)
                    .font(.subheadline)
                    .foregroundStyle(Color.afsSecondary)
            }

            HStack {
                FlightMapPreview(flight: flight)
                    .frame(height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 8))

                Spacer()

                Text(flight.status)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(statusColor.opacity(0.2))
                    .foregroundStyle(statusColor)
                    .clipShape(Capsule())
            }
        }
        .afsCardStyle()
    }

    private var statusColor: Color {
        switch flight.status {
        case "PLANNED": return .blue
        case "COMPLETED": return .green
        case "CANCELLED": return .red
        default: return .gray
        }
    }
}

struct FlightMapPreview: View {
    let flight: Flight

    var body: some View {
        Map {
            Marker(flight.origin, coordinate: flight.originCoordinate)
                .tint(.green)
            Marker(flight.destination, coordinate: flight.destinationCoordinate)
                .tint(.red)
            MapPolyline(coordinates: [flight.originCoordinate, flight.destinationCoordinate])
                .stroke(Color.afsPrimary, lineWidth: 2)
        }
        .mapStyle(.standard(elevation: .flat))
        .disabled(true)
    }
}

#Preview {
    FlightRowView(flight: MockData.flights[0])
        .padding()
        .background(Color.afsBackground)
        .preferredColorScheme(.dark)
}
