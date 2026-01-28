//
//  FlightDetailView.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI
import MapKit

struct FlightDetailView: View {
    let flight: Flight

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                FlightMapView(flight: flight)
                    .frame(height: 300)

                VStack(alignment: .leading, spacing: 20) {
                    routeSection
                    detailsSection
                    aircraftSection
                }
                .padding()
            }
        }
        .background(Color.afsBackground)
        .navigationTitle("\(flight.origin) → \(flight.destination)")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var routeSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Route")
                .font(.headline)
                .foregroundStyle(Color.afsText)

            HStack(alignment: .top, spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Circle()
                            .fill(.green)
                            .frame(width: 10, height: 10)
                        Text(flight.origin)
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundStyle(Color.afsText)
                    }
                    Text(flight.originName)
                        .font(.caption)
                        .foregroundStyle(Color.afsSecondary)
                }

                Image(systemName: "arrow.right")
                    .foregroundStyle(Color.afsPrimary)
                    .padding(.top, 4)

                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Circle()
                            .fill(.red)
                            .frame(width: 10, height: 10)
                        Text(flight.destination)
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundStyle(Color.afsText)
                    }
                    Text(flight.destinationName)
                        .font(.caption)
                        .foregroundStyle(Color.afsSecondary)
                }

                Spacer()
            }
        }
        .afsCardStyle()
    }

    private var detailsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Details")
                .font(.headline)
                .foregroundStyle(Color.afsText)

            HStack {
                detailItem(icon: "calendar", title: "Date", value: flight.formattedDepartureDate)
                Spacer()
                detailItem(icon: "clock", title: "Departure", value: flight.formattedDepartureTime)
                Spacer()
                detailItem(icon: "clock.fill", title: "Arrival", value: flight.formattedArrivalTime)
                Spacer()
                detailItem(icon: "timer", title: "Duration", value: flight.duration)
            }
        }
        .afsCardStyle()
    }

    private var aircraftSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Aircraft")
                .font(.headline)
                .foregroundStyle(Color.afsText)

            HStack {
                Image(systemName: "airplane")
                    .font(.title2)
                    .foregroundStyle(Color.afsPrimary)
                Text(flight.aircraft)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.afsText)
                Spacer()
                Text(flight.status)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.blue.opacity(0.2))
                    .foregroundStyle(.blue)
                    .clipShape(Capsule())
            }
        }
        .afsCardStyle()
    }

    private func detailItem(icon: String, title: String, value: String) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .foregroundStyle(Color.afsPrimary)
            Text(title)
                .font(.caption2)
                .foregroundStyle(Color.afsSecondary)
            Text(value)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundStyle(Color.afsText)
        }
    }
}

#Preview {
    NavigationStack {
        FlightDetailView(flight: MockData.flights[0])
    }
    .preferredColorScheme(.dark)
}
