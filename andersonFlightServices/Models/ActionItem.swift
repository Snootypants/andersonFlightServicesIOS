//
//  ActionItem.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import Foundation
import SwiftUI

struct ActionItem: Identifiable {
    let id: String
    let type: ActionItemType
    let title: String
    let subtitle: String
    let severity: ActionItemSeverity
}

enum ActionItemType: String, CaseIterable {
    case expense = "Expense"
    case dataIssue = "Data Issue"
    case invite = "Invite"

    var icon: String {
        switch self {
        case .expense: return "dollarsign.circle.fill"
        case .dataIssue: return "exclamationmark.triangle.fill"
        case .invite: return "person.badge.plus"
        }
    }

    var label: String {
        switch self {
        case .expense: return "EXPENSE"
        case .dataIssue: return "ISSUE"
        case .invite: return "INVITE"
        }
    }
}

enum ActionItemSeverity {
    case warning
    case error
    case info

    var color: Color {
        switch self {
        case .warning: return .orange
        case .error: return .red
        case .info: return .blue
        }
    }
}
