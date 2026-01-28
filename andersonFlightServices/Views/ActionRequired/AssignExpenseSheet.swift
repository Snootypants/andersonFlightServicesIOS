//
//  AssignExpenseSheet.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI

struct AssignExpenseSheet: View {
    let item: ActionItem
    @Environment(\.dismiss) private var dismiss
    @State private var selectedAircraft: Aircraft? = nil

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                expenseHeader

                Text("Select Aircraft")
                    .font(.headline)
                    .foregroundStyle(Color.afsText)
                    .frame(maxWidth: .infinity, alignment: .leading)

                LazyVStack(spacing: 12) {
                    ForEach(MockData.aircraft) { aircraft in
                        AircraftSelectionRow(
                            aircraft: aircraft,
                            isSelected: selectedAircraft?.id == aircraft.id
                        ) {
                            selectedAircraft = aircraft
                        }
                    }
                }

                Spacer()

                Button(action: assignExpense) {
                    Text("Assign to \(selectedAircraft?.tailNumber ?? "Aircraft")")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(selectedAircraft != nil ? Color.afsPrimary : Color.afsCard)
                        .foregroundStyle(selectedAircraft != nil ? .black : Color.afsSecondary)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .disabled(selectedAircraft == nil)
            }
            .padding()
            .background(Color.afsBackground)
            .navigationTitle("Assign Expense")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundStyle(Color.afsPrimary)
                }
            }
        }
    }

    private var expenseHeader: some View {
        VStack(spacing: 8) {
            Text(item.title)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(Color.afsText)
            Text(item.subtitle)
                .font(.subheadline)
                .foregroundStyle(Color.afsSecondary)
        }
        .frame(maxWidth: .infinity)
        .afsCardStyle()
    }

    private func assignExpense() {
        dismiss()
    }
}

struct AircraftSelectionRow: View {
    let aircraft: Aircraft
    let isSelected: Bool
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(aircraft.tailNumber)
                        .font(.headline)
                        .foregroundStyle(Color.afsText)
                    Text(aircraft.model)
                        .font(.caption)
                        .foregroundStyle(Color.afsSecondary)
                }

                Spacer()

                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.title2)
                        .foregroundStyle(Color.afsPrimary)
                } else {
                    Image(systemName: "circle")
                        .font(.title2)
                        .foregroundStyle(Color.afsSecondary)
                }
            }
            .padding()
            .background(isSelected ? Color.afsPrimary.opacity(0.1) : Color.afsCard)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color.afsPrimary : Color.clear, lineWidth: 2)
            )
        }
    }
}

#Preview {
    AssignExpenseSheet(item: MockData.actionItems[0])
        .preferredColorScheme(.dark)
}
