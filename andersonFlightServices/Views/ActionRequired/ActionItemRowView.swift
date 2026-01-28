//
//  ActionItemRowView.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI

struct ActionItemRowView: View {
    let item: ActionItem
    let onAssign: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: item.severity == .warning ? "exclamationmark.triangle.fill" : item.type.icon)
                    .foregroundStyle(item.severity.color)
                Text(item.type.label)
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundStyle(item.severity.color)
                Spacer()
            }

            Text(item.title)
                .font(.headline)
                .foregroundStyle(Color.afsText)

            Text(item.subtitle)
                .font(.subheadline)
                .foregroundStyle(Color.afsSecondary)

            if item.type == .expense {
                HStack {
                    Spacer()
                    Button(action: onAssign) {
                        HStack {
                            Text("Assign")
                            Image(systemName: "arrow.right")
                        }
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundStyle(Color.afsPrimary)
                    }
                }
            }
        }
        .afsCardStyle()
    }
}

#Preview {
    VStack {
        ActionItemRowView(item: MockData.actionItems[0]) {}
        ActionItemRowView(item: MockData.actionItems[2]) {}
    }
    .padding()
    .background(Color.afsBackground)
    .preferredColorScheme(.dark)
}
