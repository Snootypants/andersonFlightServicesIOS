//
//  Expense.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import Foundation

struct Expense: Identifiable, Codable {
    let id: String
    let amount: Double
    let merchant: String
    let date: String
    let category: String
    let aircraftId: String?
    let isAssigned: Bool

    var formattedAmount: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: amount)) ?? "$\(Int(amount))"
    }

    var formattedDate: String {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd"
        guard let date = inputFormatter.date(from: date) else { return self.date }
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "MMM d, yyyy"
        return outputFormatter.string(from: date)
    }
}
