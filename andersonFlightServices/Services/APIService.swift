//
//  APIService.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import Foundation

class APIService {
    static let shared = APIService()
    private let baseURL = Constants.apiBaseURL

    private init() {}

    // MARK: - Flights

    func fetchFlights() async throws -> [Flight] {
        // TODO: Implement real API call
        // For now, return mock data
        return MockData.flights
    }

    // MARK: - Expenses

    func fetchExpenses() async throws -> [Expense] {
        // TODO: Implement real API call
        return MockData.expenses
    }

    func assignExpense(expenseId: String, aircraftId: String) async throws {
        // TODO: Implement real API call
        // POST to /api/expenses/{expenseId}/assign
    }

    // MARK: - Fleet

    func fetchFleet() async throws -> [Aircraft] {
        // TODO: Implement real API call
        return MockData.aircraft
    }

    // MARK: - Action Required

    func fetchActionRequired() async throws -> [ActionItem] {
        // TODO: Implement real API call
        return MockData.actionItems
    }
}
