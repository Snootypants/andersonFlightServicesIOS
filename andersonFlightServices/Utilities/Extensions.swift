//
//  Extensions.swift
//  andersonFlightServices
//
//  Created by Caleb Belshe on 1/28/26.
//

import SwiftUI

extension Color {
    static let afsBackground = Color(red: 0.02, green: 0.02, blue: 0.09)
    static let afsCard = Color(red: 0.08, green: 0.10, blue: 0.18)
    static let afsPrimary = Color(red: 0.0, green: 0.74, blue: 0.78)
    static let afsText = Color(red: 0.97, green: 0.98, blue: 0.99)
    static let afsSecondary = Color(red: 0.55, green: 0.57, blue: 0.67)
}

extension View {
    func afsCardStyle() -> some View {
        self
            .padding()
            .background(Color.afsCard)
            .cornerRadius(12)
    }
}
