//
//  Category.swift
//  RealLifeQuest
//
//  Created by Z K on 15.08.25.
//


import Foundation

enum Category: String, Codable, CaseIterable { case mental, physical }

struct PassiveHabit: Identifiable {
    let id = UUID()
    var name: String
    var icon: String              // SF Symbol name for now
    var category: Category
    var weight: Int               // 1...10
    var streakDays: Int           // current streak (days)

    var stars: Int {              // 0..3 for 7/21/42
        if streakDays >= 42 { return 3 }
        if streakDays >= 21 { return 2 }
        if streakDays >= 7  { return 1 }
        return 0
    }
}

struct ActiveSkill: Identifiable {
    let id = UUID()
    var name: String
    var icon: String              // SF Symbol
    var level: Int
    var xp: Double                // current XP in this level
    var xpToNext: Double
    var dailyBasePoints: Int      // base points this skill contributes per day at 100% target
    var mentalShare: Double       // 0...1 (physicalShare = 1 - mentalShare)

    var xpProgress: Double { xpToNext > 0 ? min(max(xp/xpToNext, 0), 1) : 0 }
    var physicalShare: Double { 1 - mentalShare }
}
