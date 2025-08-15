//
//  ActiveCard.swift
//  RealLifeQuest
//
//  Created by Z K on 15.08.25.
//


import SwiftUI

struct ActiveCard: View {
    let skill: ActiveSkill
    var boostText: String? = nil // e.g. "+30% XP"

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                ZStack {
                    RoundedRectangle(cornerRadius: 10).fill(Palette.sand)
                    Image(systemName: skill.icon).foregroundStyle(Palette.cocoa)
                }
                .frame(width: 44, height: 44)

                VStack(alignment: .leading, spacing: 2) {
                    Text(skill.name).foregroundStyle(Palette.cocoa).font(.headline)
                    Text("Lv. \(skill.level)").foregroundStyle(Palette.cocoa.opacity(0.7)).font(.subheadline)
                }

                Spacer()

                if let boost = boostText {
                    Text(boost)
                        .font(.caption).foregroundStyle(Palette.cocoa)
                        .padding(.horizontal, 8).padding(.vertical, 4)
                        .background(Palette.cream).clipShape(Capsule())
                }
            }

            // XP bar
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 8).fill(Palette.sand.opacity(0.8)).frame(height: 10)
                RoundedRectangle(cornerRadius: 8).fill(Palette.sage)
                    .frame(width: skill.xpProgress.clamped01() * barWidth, height: 10)
                    .animation(.easeInOut(duration: 0.35), value: skill.xpProgress)
            }

            HStack {
                Text("\(Int(skill.xp))/\(Int(skill.xpToNext)) XP")
                    .font(.caption).foregroundStyle(Palette.cocoa.opacity(0.8))
                Spacer()
                Text("\(Int(skill.mentalShare * 100))% mental • \(Int((1 - skill.mentalShare) * 100))% physical")
                    .font(.caption2).foregroundStyle(Palette.cocoa.opacity(0.6))
            }
        }
        .padding(12)
        .background(Palette.cream)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(radius: 2, y: 1)
    }

    private var barWidth: CGFloat { 1 } // width controlled by parent
}

private extension Double {
    func clamped01() -> CGFloat { CGFloat(min(max(self, 0), 1)) }
}
