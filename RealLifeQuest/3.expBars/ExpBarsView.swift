//
//  ExpBarsView.swift
//  RealLifeQuest
//
//  Created by Z K on 15.08.25.
//


import SwiftUI

struct ExpBarsView: View {
    var mental: Double // 0...1
    var physical: Double // 0...1

    var body: some View {
        VStack(spacing: 12) {
            bar(title: "Mental", value: mental)
            bar(title: "Physical", value: physical)
        }
    }

    private func bar(title: String, value: Double) -> some View {
        VStack(spacing: 6) {
            HStack {
                Text(title).foregroundStyle(Palette.cocoa).font(.subheadline)
                Spacer()
                Text("\(Int(round(value * 100)))%").foregroundStyle(Palette.cocoa).font(.subheadline.weight(.semibold))
            }
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 10).fill(Palette.sand.opacity(0.8)).frame(height: 12)
                RoundedRectangle(cornerRadius: 10).fill(Palette.sage).frame(width: max(0, value).clamped01() * barWidth, height: 12)
                    .animation(.easeInOut(duration: 0.35), value: value)
            }
        }
    }

    private var barWidth: CGFloat { 1 } // width controlled by parent
}

private extension Double {
    func clamped01() -> CGFloat { CGFloat(min(max(self, 0), 1)) }
}
