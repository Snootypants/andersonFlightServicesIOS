//
//  Aircraft.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import Foundation

struct Aircraft: Identifiable, Codable {
    let id: String
    let tailNumber: String
    let model: String
    let totalHours: Double
    let totalExpenses: Double
    let costPerHour: Double

    var formattedTotalExpenses: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: totalExpenses)) ?? "$\(Int(totalExpenses))"
    }

    var formattedCostPerHour: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: costPerHour)) ?? "$\(Int(costPerHour))"
    }

    var formattedHours: String {
        String(format: "%.1f hrs", totalHours)
    }
}
