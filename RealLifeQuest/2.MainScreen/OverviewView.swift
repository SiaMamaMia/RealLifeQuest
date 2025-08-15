//
//  OverviewView.swift
//  RealLifeQuest
//
//  Created by Z K on 15.08.25.
//


import SwiftUI

struct OverviewView: View {
    @EnvironmentObject var appState: AppState

    private let passiveColumns = Array(repeating: GridItem(.flexible(), spacing: 8), count: 4)

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Meta Bars
                VStack(alignment: .leading, spacing: 8) {
                    Text("RealLifeQuest")
                        .font(.title).bold().foregroundStyle(Palette.cocoa)
                    GeometryReader { geo in
                        ExpBarsView(mental: appState.mentalPercent,
                                    physical: appState.physicalPercent)
                            .frame(width: geo.size.width)
                    }
                    .frame(height: 48)
                }

                // Passives
                VStack(alignment: .leading, spacing: 8) {
                    Text("Passive Foundations")
                        .font(.headline).foregroundStyle(Palette.cocoa)
                    LazyVGrid(columns: passiveColumns, spacing: 8) {
                        ForEach(appState.passives.prefix(8)) { p in
                            PassiveBadge(habit: p)
                        }
                    }
                }

                // Actives
                VStack(alignment: .leading, spacing: 8) {
                    Text("Active Skills")
                        .font(.headline).foregroundStyle(Palette.cocoa)
                    VStack(spacing: 10) {
                        ForEach(appState.actives) { a in
                            ActiveCard(skill: a, boostText: nil) // put "+30% XP" when a passive 42d streak is active
                        }
                    }
                }
            }
            .padding(16)
            .background(Palette.cream.ignoresSafeArea())
        }
        .background(Palette.cream)
    }
}

#Preview {
    OverviewView().environmentObject(AppState())
}
