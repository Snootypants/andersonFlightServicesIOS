//
//  ActionRequiredListView.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI

struct ActionRequiredListView: View {
    @State private var actionItems = MockData.actionItems
    @State private var selectedFilter: ActionItemType? = nil
    @State private var showingAssignSheet = false
    @State private var selectedExpenseItem: ActionItem? = nil

    var filteredItems: [ActionItem] {
        if let filter = selectedFilter {
            return actionItems.filter { $0.type == filter }
        }
        return actionItems
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                filterBar
                    .padding(.horizontal)
                    .padding(.vertical, 8)

                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(filteredItems) { item in
                            ActionItemRowView(item: item) {
                                if item.type == .expense {
                                    selectedExpenseItem = item
                                    showingAssignSheet = true
                                }
                            }
                        }
                    }
                    .padding()
                }
            }
            .background(Color.afsBackground)
            .navigationTitle("Action Required")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Text("\(actionItems.count)")
                        .font(.caption)
                        .fontWeight(.bold)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.red)
                        .foregroundStyle(.white)
                        .clipShape(Capsule())
                }
            }
            .sheet(isPresented: $showingAssignSheet) {
                if let item = selectedExpenseItem {
                    AssignExpenseSheet(item: item)
                        .presentationDetents([.medium])
                }
            }
        }
    }

    private var filterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                FilterChip(title: "All", isSelected: selectedFilter == nil) {
                    selectedFilter = nil
                }

                ForEach(ActionItemType.allCases, id: \.self) { type in
                    FilterChip(title: type.rawValue, isSelected: selectedFilter == type) {
                        selectedFilter = type
                    }
                }
            }
        }
    }
}

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.afsPrimary : Color.afsCard)
                .foregroundStyle(isSelected ? .black : Color.afsText)
                .clipShape(Capsule())
        }
    }
}

#Preview {
    ActionRequiredListView()
        .preferredColorScheme(.dark)
}
