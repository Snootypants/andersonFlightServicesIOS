//
//  MainTabView.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0

    private var actionRequiredCount: Int {
        MockData.actionItems.count
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            FlightsListView()
                .tabItem {
                    Label("Flights", systemImage: "airplane")
                }
                .tag(0)

            ExpensesListView()
                .tabItem {
                    Label("Expenses", systemImage: "dollarsign.circle")
                }
                .tag(1)

            FleetListView()
                .tabItem {
                    Label("Fleet", systemImage: "airplane.circle")
                }
                .tag(2)

            ActionRequiredListView()
                .tabItem {
                    Label("Action", systemImage: "bell.fill")
                }
                .badge(actionRequiredCount)
                .tag(3)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
                .tag(4)
        }
        .tint(Color.afsPrimary)
    }
}

#Preview {
    MainTabView()
        .preferredColorScheme(.dark)
}
