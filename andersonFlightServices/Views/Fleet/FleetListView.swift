//
//  FleetListView.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI

struct FleetListView: View {
    @State private var aircraft = MockData.aircraft

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(aircraft) { plane in
                        NavigationLink(destination: AircraftDetailView(aircraft: plane)) {
                            AircraftRowView(aircraft: plane)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .background(Color.afsBackground)
            .navigationTitle("Fleet")
        }
    }
}

struct AircraftRowView: View {
    let aircraft: Aircraft

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(aircraft.tailNumber)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(Color.afsText)
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundStyle(Color.afsSecondary)
            }

            Text(aircraft.model)
                .font(.subheadline)
                .foregroundStyle(Color.afsPrimary)

            HStack {
                VStack(alignment: .leading) {
                    Text(aircraft.formattedHours)
                        .font(.headline)
                        .foregroundStyle(Color.afsText)
                    Text("Total Hours")
                        .font(.caption)
                        .foregroundStyle(Color.afsSecondary)
                }

                Spacer()

                VStack(alignment: .center) {
                    Text(aircraft.formattedTotalExpenses)
                        .font(.headline)
                        .foregroundStyle(Color.afsText)
                    Text("Total Expenses")
                        .font(.caption)
                        .foregroundStyle(Color.afsSecondary)
                }

                Spacer()

                VStack(alignment: .trailing) {
                    Text("\(aircraft.formattedCostPerHour)/hr")
                        .font(.headline)
                        .foregroundStyle(Color.afsText)
                    Text("Cost per Hour")
                        .font(.caption)
                        .foregroundStyle(Color.afsSecondary)
                }
            }
        }
        .afsCardStyle()
    }
}

#Preview {
    FleetListView()
        .preferredColorScheme(.dark)
}
