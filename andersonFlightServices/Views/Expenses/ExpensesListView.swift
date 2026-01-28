//
//  ExpensesListView.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI

struct ExpensesListView: View {
    @State private var expenses = MockData.expenses
    @State private var filterOption = FilterOption.all

    enum FilterOption: String, CaseIterable {
        case all = "All"
        case unassigned = "Unassigned"
        case assigned = "Assigned"
    }

    var filteredExpenses: [Expense] {
        switch filterOption {
        case .all:
            return expenses
        case .unassigned:
            return expenses.filter { !$0.isAssigned }
        case .assigned:
            return expenses.filter { $0.isAssigned }
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(filteredExpenses) { expense in
                        ExpenseRowView(expense: expense)
                    }
                }
                .padding()
            }
            .background(Color.afsBackground)
            .navigationTitle("Expenses")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        ForEach(FilterOption.allCases, id: \.self) { option in
                            Button(option.rawValue) {
                                filterOption = option
                            }
                        }
                    } label: {
                        Label("Filter", systemImage: "line.3.horizontal.decrease.circle")
                            .foregroundStyle(Color.afsPrimary)
                    }
                }
            }
        }
    }
}

#Preview {
    ExpensesListView()
        .preferredColorScheme(.dark)
}
