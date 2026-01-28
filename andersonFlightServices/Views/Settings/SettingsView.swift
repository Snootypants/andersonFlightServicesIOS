//
//  SettingsView.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    profileRow
                }

                Section("Account") {
                    settingsRow(icon: "person.circle", title: "Profile", color: .blue)
                    settingsRow(icon: "bell.fill", title: "Notifications", color: .red)
                    settingsRow(icon: "arrow.triangle.2.circlepath", title: "Sync Status", color: .green, detail: "Last synced: Just now")
                }

                Section("App") {
                    settingsRow(icon: "info.circle", title: "About", color: .gray, detail: "Version \(Constants.appVersion)")
                    settingsRow(icon: "questionmark.circle", title: "Help & Support", color: .purple)
                }

                Section {
                    Button(action: logout) {
                        HStack {
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                                .foregroundStyle(.red)
                            Text("Log Out")
                                .foregroundStyle(.red)
                        }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.afsBackground)
            .navigationTitle("Settings")
        }
    }

    private var profileRow: some View {
        HStack(spacing: 16) {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 50))
                .foregroundStyle(Color.afsPrimary)

            VStack(alignment: .leading, spacing: 4) {
                Text("Caleb Belshe")
                    .font(.headline)
                    .foregroundStyle(Color.afsText)
                Text("caleb@andersonflightservices.com")
                    .font(.caption)
                    .foregroundStyle(Color.afsSecondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(Color.afsSecondary)
        }
        .padding(.vertical, 8)
    }

    private func settingsRow(icon: String, title: String, color: Color, detail: String? = nil) -> some View {
        HStack {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(color)
                .frame(width: 28)

            Text(title)
                .foregroundStyle(Color.afsText)

            Spacer()

            if let detail = detail {
                Text(detail)
                    .font(.caption)
                    .foregroundStyle(Color.afsSecondary)
            }

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(Color.afsSecondary)
        }
    }

    private func logout() {
        // Placeholder for logout functionality
    }
}

#Preview {
    SettingsView()
        .preferredColorScheme(.dark)
}
