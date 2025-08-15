//
//  AppState.swift
//  RealLifeQuest
//
//  Created by Z K on 15.08.25.
//


import Foundation

final class AppState: ObservableObject {
    // Simple sample data so the UI runs
    @Published var passives: [PassiveHabit] = [
        .init(name: "No Porn",        icon: "eye.slash",   category: .mental,   weight: 10, streakDays: 12),
        .init(name: "No Doomscroll",  icon: "iphone.slash",category: .mental,   weight: 8,  streakDays: 5),
        .init(name: "No Smoking",     icon: "nosign",      category: .physical, weight: 3,  streakDays: 30),
        .init(name: "Food −",         icon: "leaf",        category: .physical, weight: 7,  streakDays: 21),
    ]

    @Published var actives: [ActiveSkill] = [
        .init(name: "Meditation", icon: "brain.head.profile", level: 3, xp: 40, xpToNext: 100,
              dailyBasePoints: 6, mentalShare: 1.0),
        .init(name: "Programming", icon: "curlybraces", level: 5, xp: 90, xpToNext: 120,
              dailyBasePoints: 4, mentalShare: 1.0),
        .init(name: "Swimming", icon: "figure.pool.swim", level: 2, xp: 15, xpToNext: 60,
              dailyBasePoints: 5, mentalShare: 0.2),
    ]

    // --- Very simple percent preview (passives w/42d cap, actives with 21d window) ---
    private let passiveWindow = 42
    private let activeWindow  = 21

    var mentalPercent: Double {
        percent(for: .mental)
    }
    var physicalPercent: Double {
        percent(for: .physical)
    }

    private func percent(for category: Category) -> Double {
        // Passive current points and max
        let passivesInCat = passives.filter { $0.category == category }
        let passivePoints = passivesInCat.reduce(0) { $0 + min($1.streakDays, passiveWindow) * $1.weight }
        let passiveMax    = passivesInCat.reduce(0) { $0 + passiveWindow * $1.weight }

        // Active rough window max (no history yet, so use base capacity as window max)
        let activesInCat  = actives
        let activeMax = activesInCat.reduce(0.0) { acc, a in
            let share = (category == .mental) ? a.mentalShare : a.physicalShare
            return acc + share * Double(activeWindow * a.dailyBasePoints)
        }

        // For now we don’t track history; use a tiny demo fill = 30% of max
        // (You’ll replace this with a rolling 21-day sum later.)
        let activePoints = activeMax * 0.3

        let total = Double(passivePoints) + activePoints
        let totalMax = Double(passiveMax) + activeMax
        return totalMax > 0 ? min(max(total / totalMax, 0), 1) : 0
    }
}
