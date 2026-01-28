//
//  AircraftDetailView.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI

struct AircraftDetailView: View {
    let aircraft: Aircraft

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                headerSection
                statsSection
                costsSection
            }
            .padding()
        }
        .background(Color.afsBackground)
        .navigationTitle(aircraft.tailNumber)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var headerSection: some View {
        VStack(spacing: 12) {
            Image(systemName: "airplane")
                .font(.system(size: 60))
                .foregroundStyle(Color.afsPrimary)

            Text(aircraft.tailNumber)
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(Color.afsText)

            Text(aircraft.model)
                .font(.title3)
                .foregroundStyle(Color.afsSecondary)
        }
        .frame(maxWidth: .infinity)
        .afsCardStyle()
    }

    private var statsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Statistics")
                .font(.headline)
                .foregroundStyle(Color.afsText)

            HStack {
                statItem(icon: "clock.fill", title: "Total Hours", value: aircraft.formattedHours)
                Spacer()
                statItem(icon: "chart.bar.fill", title: "Total Expenses", value: aircraft.formattedTotalExpenses)
            }
        }
        .afsCardStyle()
    }

    private var costsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Cost Analysis")
                .font(.headline)
                .foregroundStyle(Color.afsText)

            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Cost per Hour")
                        .font(.caption)
                        .foregroundStyle(Color.afsSecondary)
                    Text(aircraft.formattedCostPerHour)
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.afsPrimary)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text("Avg Monthly")
                        .font(.caption)
                        .foregroundStyle(Color.afsSecondary)
                    Text(formatCurrency(aircraft.totalExpenses / 12))
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundStyle(Color.afsText)
                }
            }
        }
        .afsCardStyle()
    }

    private func statItem(icon: String, title: String, value: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(Color.afsPrimary)
            Text(title)
                .font(.caption)
                .foregroundStyle(Color.afsSecondary)
            Text(value)
                .font(.headline)
                .foregroundStyle(Color.afsText)
        }
        .frame(maxWidth: .infinity)
    }

    private func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: value)) ?? "$\(Int(value))"
    }
}

#Preview {
    NavigationStack {
        AircraftDetailView(aircraft: MockData.aircraft[0])
    }
    .preferredColorScheme(.dark)
}
