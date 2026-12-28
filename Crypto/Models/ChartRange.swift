//
//  ChartRange.swift
//  Crypto
//

import Foundation

nonisolated enum ChartRange: String, CaseIterable, Identifiable, Sendable {
    case day = "1D"
    case week = "1W"
    case month = "1M"
    case year = "1Y"
    
    var id: Self { self }
    
    var days: String {
        switch self {
        case .day: "1"
        case .week: "7"
        case .month: "30"
        case .year: "365"
        }
    }
    
    var axisFormat: Date.FormatStyle {
        switch self {
        case .day: .dateTime.hour()
        case .week: .dateTime.weekday(.abbreviated)
        case .month: .dateTime.day().month(.abbreviated)
        case .year: .dateTime.month(.abbreviated)
        }
    }
}
