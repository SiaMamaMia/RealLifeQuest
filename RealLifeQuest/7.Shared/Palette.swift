//
//  Palette.swift
//  RealLifeQuest
//
//  Created by Z K on 15.08.25.
//


import SwiftUI

enum Palette {
    static let cream  = Color(hex: "#F5F0E6")
    static let sand   = Color(hex: "#F0E9CD")
    static let sage   = Color(hex: "#A8B485")
    static let cocoa  = Color(hex: "#8C5441")
}

extension Color {
    init(hex: String) {
        var hex = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        if hex.hasPrefix("#") { hex.removeFirst() }
        var rgb: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&rgb)
        self.init(.sRGB,
                  red: Double((rgb >> 16) & 0xFF)/255.0,
                  green: Double((rgb >> 8) & 0xFF)/255.0,
                  blue: Double(rgb & 0xFF)/255.0,
                  opacity: 1.0)
    }
}
