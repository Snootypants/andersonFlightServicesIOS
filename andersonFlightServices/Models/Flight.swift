//
//  Flight.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import Foundation
import CoreLocation

struct Flight: Identifiable, Codable {
    let id: String
    let origin: String
    let originName: String
    let destination: String
    let destinationName: String
    let aircraft: String
    let departureTime: String
    let arrivalTime: String
    let duration: String
    let status: String

    var originCoordinate: CLLocationCoordinate2D {
        AirportCoordinates.coordinates[origin] ?? CLLocationCoordinate2D(latitude: 0, longitude: 0)
    }

    var destinationCoordinate: CLLocationCoordinate2D {
        AirportCoordinates.coordinates[destination] ?? CLLocationCoordinate2D(latitude: 0, longitude: 0)
    }

    var formattedDepartureDate: String {
        formatDate(departureTime)
    }

    var formattedDepartureTime: String {
        formatTime(departureTime)
    }

    var formattedArrivalTime: String {
        formatTime(arrivalTime)
    }

    private func formatDate(_ isoString: String) -> String {
        let formatter = ISO8601DateFormatter()
        guard let date = formatter.date(from: isoString) else { return isoString }
        let displayFormatter = DateFormatter()
        displayFormatter.dateFormat = "MMM d, yyyy"
        return displayFormatter.string(from: date)
    }

    private func formatTime(_ isoString: String) -> String {
        let formatter = ISO8601DateFormatter()
        guard let date = formatter.date(from: isoString) else { return isoString }
        let displayFormatter = DateFormatter()
        displayFormatter.dateFormat = "HH:mm"
        return displayFormatter.string(from: date)
    }
}

enum AirportCoordinates {
    static let coordinates: [String: CLLocationCoordinate2D] = [
        "KTXK": CLLocationCoordinate2D(latitude: 33.4537, longitude: -93.9910),
        "TIST": CLLocationCoordinate2D(latitude: 18.3373, longitude: -64.9734),
        "KHOU": CLLocationCoordinate2D(latitude: 29.6454, longitude: -95.2789),
        "KFYV": CLLocationCoordinate2D(latitude: 36.0051, longitude: -94.1700),
        "KTEB": CLLocationCoordinate2D(latitude: 40.8500, longitude: -74.0608)
    ]
}
