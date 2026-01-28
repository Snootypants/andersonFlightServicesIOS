//
//  ExpenseRowView.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI

struct ExpenseRowView: View {
    let expense: Expense

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: "dollarsign.circle.fill")
                .font(.title)
                .foregroundStyle(Color.afsPrimary)

            VStack(alignment: .leading, spacing: 4) {
                Text(expense.formattedAmount)
                    .font(.headline)
                    .foregroundStyle(Color.afsText)
                Text(expense.merchant)
                    .font(.subheadline)
                    .foregroundStyle(Color.afsSecondary)
                    .lineLimit(1)
                HStack {
                    Text(expense.formattedDate)
                        .font(.caption)
                        .foregroundStyle(Color.afsSecondary)
                    Text("•")
                        .foregroundStyle(Color.afsSecondary)
                    Text(expense.category)
                        .font(.caption)
                        .foregroundStyle(Color.afsSecondary)
                }
            }

            Spacer()

            if expense.isAssigned {
                HStack(spacing: 4) {
                    Image(systemName: "airplane")
                        .font(.caption)
                    Text(expense.aircraftId ?? "")
                        .font(.caption)
                        .fontWeight(.medium)
                }
                .foregroundStyle(Color.afsPrimary)
            } else {
                HStack(spacing: 4) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .font(.caption)
                    Text("Unassigned")
                        .font(.caption)
                        .fontWeight(.medium)
                }
                .foregroundStyle(.orange)
            }
        }
        .afsCardStyle()
    }
}

#Preview {
    VStack {
        ExpenseRowView(expense: MockData.expenses[0])
        ExpenseRowView(expense: MockData.expenses[2])
    }
    .padding()
    .background(Color.afsBackground)
    .preferredColorScheme(.dark)
}
