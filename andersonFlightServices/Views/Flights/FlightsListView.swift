//
//  FlightsListView.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI

struct FlightsListView: View {
    @State private var flights = MockData.flights
    @State private var sortOrder = SortOrder.date

    enum SortOrder: String, CaseIterable {
        case date = "Date"
        case aircraft = "Aircraft"
        case duration = "Duration"
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(flights) { flight in
                        NavigationLink(destination: FlightDetailView(flight: flight)) {
                            FlightRowView(flight: flight)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .background(Color.afsBackground)
            .navigationTitle("Flights")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        ForEach(SortOrder.allCases, id: \.self) { order in
                            Button(order.rawValue) {
                                sortOrder = order
                            }
                        }
                    } label: {
                        Label("Sort", systemImage: "arrow.up.arrow.down")
                            .foregroundStyle(Color.afsPrimary)
                    }
                }
            }
        }
    }
}

#Preview {
    FlightsListView()
        .preferredColorScheme(.dark)
}
