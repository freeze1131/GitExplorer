//
//  Theme.swift
//  ConcurrencyPractice
//
//  Created by Acoman on 13.03.2026.
//

import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

struct Theme {
    // Backgrounds
    static let background = Color(hex: "0D1117")
    static let cardBackground = Color(hex: "161B22")
    static let border = Color(hex: "30363D")
    
    // Text
    static let primaryText = Color(hex: "E6EDF3")
    static let secondaryText = Color(hex: "7D8590")
    static let repoBlue = Color(hex: "58A6FF")
    
    // Accents
    static let starYellow = Color(hex: "E3B341")
    static let accentGreen = Color(hex: "238636")
}
