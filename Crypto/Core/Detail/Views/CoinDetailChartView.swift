//
//  CoinDetailChartView.swift
//  Crypto
//

import SwiftUI
import Charts

struct CoinDetailChartView: View {
    @State private var coinChartDetailViewModel: CoinChartDetailViewModel
    
    init(coinID: String, coinDetailDataService: any CoinDetailDataServiceProtocol) {
        _coinChartDetailViewModel = .init(initialValue: CoinChartDetailViewModel(coinID: coinID, coinDetailDataService: coinDetailDataService))
    }
    
    var body: some View {
        VStack(spacing: 16) {
            chartContent
            Picker("Chart Range", selection: $coinChartDetailViewModel.selectedRange) {
                ForEach(ChartRange.allCases) { range in
                    Text(range.rawValue)
                        .tag(range)
                }
            }
            .pickerStyle(.segmented)
        }
        .task(id: coinChartDetailViewModel.selectedRange) {
            await coinChartDetailViewModel.loadChartData()
        }
    }
    
    @ViewBuilder
    private var chartContent: some View {
        if !coinChartDetailViewModel.points.isEmpty {
            PriceLineChart(points: coinChartDetailViewModel.points, range: coinChartDetailViewModel.selectedRange)
                .id(coinChartDetailViewModel.selectedRange)
        } else if coinChartDetailViewModel.isFailed {
            ContentUnavailableView("Chart unavailable", systemImage: "chart.line.downtrend.xyaxis")
        } else {
            ProgressView()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}


private struct PriceLineChart: View {
    private struct PricePoint: Identifiable {
        let date: Date
        let price: Decimal
        var id: Date { date }
    }
    @State private var progress: CGFloat = 0
    private let points: [PricePoint]
    private let range: ChartRange
    private let yDomain: ClosedRange<Decimal>
    private let lineColor: Color
    
    init(points: [ChartPoint], range: ChartRange) {
        let pricePoints = points.compactMap { chartPoint in
            chartPoint.value.map { PricePoint(date: chartPoint.date, price: $0) }
        }
        let prices = pricePoints.map { $0.price }
        let low = prices.min() ?? 0
        let high = prices.max() ?? 1
        self.points = pricePoints
        self.range = range
        self.yDomain = low...high
        self.lineColor = (prices.last ?? 0) >= (prices.first ?? 0) ? Color.theme.themeGreenColor : Color.theme.themeRedColor
    }
    
    var body: some View {
        Chart {
            ForEach(points) { point in
                AreaMark(x: .value("Date", point.date), yStart: .value("Baseline", yDomain.lowerBound), yEnd: .value("Price", point.price))
                    .foregroundStyle(LinearGradient(colors: [lineColor.opacity(0.7), .clear], startPoint: .top, endPoint: .bottom))
                LineMark(x: .value("Date", point.date), y: .value("Price", point.price))
                    .foregroundStyle(lineColor)
            }
        }
        .chartYScale(domain: yDomain, range: .plotDimension(padding: 10 ))
        .chartXAxis {
            AxisMarks(values: .automatic(desiredCount: 5)) { _ in
                AxisGridLine()
                AxisValueLabel(format: range.axisFormat)
            }
        }
        .chartYAxis {
            AxisMarks(position: .leading, values: .automatic(desiredCount: 5)) { value in
                AxisGridLine()
                AxisValueLabel {
                    if let price = value.as(Decimal.self) {
                        Text(price, format: .compactPrice(code: Configuration.currencyCode))
                    }
                }
            }
        }
        .chartPlotStyle { plotArea in
            plotArea.mask(alignment: .leading) {
                Rectangle()
                    .scaleEffect(x: progress, anchor: .leading)
            }
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1)) {
                progress = 1
            }
        }
    }
}
