//
//  MockData.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import Foundation

enum MockData {
    static let flights = [
        Flight(
            id: "1",
            origin: "KTXK",
            originName: "Texarkana Regional",
            destination: "TIST",
            destinationName: "Cyril E. King",
            aircraft: "N609EZ",
            departureTime: "2026-01-29T10:00:00",
            arrivalTime: "2026-01-29T13:24:00",
            duration: "3h 25m",
            status: "PLANNED"
        ),
        Flight(
            id: "2",
            origin: "KTXK",
            originName: "Texarkana Regional",
            destination: "KHOU",
            destinationName: "Houston Hobby",
            aircraft: "N609EZ",
            departureTime: "2026-01-06T09:45:00",
            arrivalTime: "2026-01-06T10:27:00",
            duration: "42m",
            status: "PLANNED"
        ),
        Flight(
            id: "3",
            origin: "KFYV",
            originName: "Drake Field",
            destination: "KTXK",
            destinationName: "Texarkana Regional",
            aircraft: "N609EZ",
            departureTime: "2026-01-03T19:30:00",
            arrivalTime: "2026-01-03T19:53:00",
            duration: "23m",
            status: "PLANNED"
        ),
        Flight(
            id: "4",
            origin: "KTXK",
            originName: "Texarkana Regional",
            destination: "KTEB",
            destinationName: "Teterboro",
            aircraft: "N609EZ",
            departureTime: "2026-01-03T07:35:00",
            arrivalTime: "2026-01-03T09:47:00",
            duration: "2h 12m",
            status: "PLANNED"
        )
    ]

    static let expenses = [
        Expense(
            id: "1",
            amount: 4499,
            merchant: "Merpago*elmolinito Bariloche Ar",
            date: "2026-01-26",
            category: "Other",
            aircraftId: nil,
            isAssigned: false
        ),
        Expense(
            id: "2",
            amount: 420,
            merchant: "Merpago*aa2000 Caba Ar",
            date: "2026-01-26",
            category: "Other",
            aircraftId: nil,
            isAssigned: false
        ),
        Expense(
            id: "3",
            amount: 25204,
            merchant: "Grupo Emr Sa-arelauqsan Carlos De Barilorn",
            date: "2026-01-25",
            category: "Transportation",
            aircraftId: "N609EZ",
            isAssigned: true
        ),
        Expense(
            id: "4",
            amount: 7323,
            merchant: "Cerveceria Kunstmannbariloche Rn",
            date: "2026-01-25",
            category: "Meals",
            aircraftId: "N609EZ",
            isAssigned: true
        )
    ]

    static let aircraft = [
        Aircraft(
            id: "1",
            tailNumber: "N609EZ",
            model: "Pilatus PC-12",
            totalHours: 127.5,
            totalExpenses: 892451,
            costPerHour: 7000
        ),
        Aircraft(
            id: "2",
            tailNumber: "N350AF",
            model: "Citation CJ3",
            totalHours: 45.2,
            totalExpenses: 156230,
            costPerHour: 3456
        ),
        Aircraft(
            id: "3",
            tailNumber: "N73AF",
            model: "King Air 350",
            totalHours: 89.7,
            totalExpenses: 423100,
            costPerHour: 4716
        )
    ]

    static let actionItems = [
        ActionItem(
            id: "1",
            type: .expense,
            title: "$4,499 - Merpago*elmolinito",
            subtitle: "Jan 26, 2026 • Unassigned",
            severity: .warning
        ),
        ActionItem(
            id: "2",
            type: .expense,
            title: "$420 - Merpago*aa2000",
            subtitle: "Jan 26, 2026 • Unassigned",
            severity: .warning
        ),
        ActionItem(
            id: "3",
            type: .dataIssue,
            title: "N609EZ missing flight hours",
            subtitle: "Flight data incomplete",
            severity: .error
        ),
        ActionItem(
            id: "4",
            type: .invite,
            title: "andysalinass@gmail.com",
            subtitle: "Pending 9 hours",
            severity: .info
        )
    ]
}
