//
//  StatisticView.swift
//  Crypto
//

import SwiftUI

struct StatisticView: View {
    let stat: StatisticModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(stat.title)
                .font(.caption)
                .foregroundStyle(Color.theme.secondaryText)
            Text(stat.valueString)
                .font(.headline)
                .foregroundStyle(Color.theme.accent)

                let isPositive = stat.percentageChange ?? 0 >= 0
                HStack(spacing: 4) {
                    Image(systemName: "triangle.fill")
                        .font(.caption2)
                        .rotationEffect(Angle(degrees: isPositive ? 0 : 180))
                    Text(stat.percentageChange ?? 0, format: .cryptoPercentage)
                        .font(.caption)
                        .bold()
                }
                .foregroundStyle(isPositive ? Color.theme.themeGreenColor : Color.theme.themeRedColor)
                .opacity(stat.percentageChange == nil ? 0.0 : 1.0)
        }
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    StatisticView(stat: .init(title: "Test", value: .percentage(24), percentageChange: -0.79))
}
