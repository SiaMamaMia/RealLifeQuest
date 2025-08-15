//
//  PassiveBadge.swift
//  RealLifeQuest
//
//  Created by Z K on 15.08.25.
//


import SwiftUI

struct PassiveBadge: View {
    let habit: PassiveHabit

    var body: some View {
        VStack(spacing: 6) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Palette.sand)
                    .shadow(radius: 2, y: 1)
                Image(systemName: habit.icon)
                    .font(.title2)
                    .foregroundStyle(Palette.cocoa)
                    .padding(16)
            }
            .frame(height: 72)

            Text("\(habit.streakDays)d")
                .font(.caption).foregroundStyle(Palette.cocoa)

            HStack(spacing: 2) {
                ForEach(0..<3) { i in
                    Image(systemName: i < habit.stars ? "star.fill" : "star")
                        .font(.caption2)
                        .foregroundStyle(Palette.cocoa.opacity(i < habit.stars ? 1 : 0.35))
                }
            }
        }
        .padding(8)
        .background(Palette.cream.opacity(0.0001)) // tap area
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
