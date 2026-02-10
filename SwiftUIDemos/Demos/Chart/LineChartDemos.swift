//
//  LineChartDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/7/14.
//

import Charts
import SwiftUI

struct ProfitOverTime {
    var date: Date
    var profit: Double

    init(date: String, profit: Double) {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"

        self.date = dateFormatter.date(from: date) ?? Date.distantPast
        self.profit = profit
    }
}

/// Swift 会基于我们为图表提供的数据帮我们自动配置图表的轴，
/// 有时候，我们可以通过自定义的 “轴配置” 来更清楚地传递数据。
/// - 指定范围
/// - 选择指定的值，比如：类别（Category）,日期（Date)，数值等。
/// - 设置表示每个值的网格线（有水平和垂直的），刻度，或表示每个数值的标签（Label）
/// https://developer.apple.com/documentation/charts/chart
struct LineChartDemo1: View {
    let departmentAProfit: [ProfitOverTime] = [
        ProfitOverTime(
            date: "2023-01-01",
            profit: 500
        ),
        ProfitOverTime(
            date: "2023-02-01",
            profit: 800
        ),
        ProfitOverTime(
            date: "2023-03-01",
            profit: 600
        )
    ]

    let departmentBProfit: [ProfitOverTime] = [
        ProfitOverTime(
            date: "2023-01-01",
            profit: 700
        ),
        ProfitOverTime(
            date: "2023-02-01",
            profit: 900
        ),
        ProfitOverTime(
            date: "2023-03-01",
            profit: 1200
        )
    ]

    var body: some View {
        Chart {
            ForEach(departmentAProfit, id: \.date) { item in
                LineMark(
                    x: .value("Date", item.date),
                    y: .value("Profit A", item.profit),
                    series: .value("Company", "A")
                )
                .foregroundStyle(.blue)
            }
            ForEach(departmentBProfit, id: \.date) { item in
                LineMark(
                    x: .value("Date", item.date),
                    y: .value("Profit A", item.profit),
                    series: .value("Company", "B")
                )
                .foregroundStyle(.green)
            }
            RuleMark(
                y: .value("Threshold", 700)
            )
            .foregroundStyle(.red)
        }
    }
}

struct LineChartDemos_Previews: PreviewProvider {
    static var previews: some View {
        LineChartDemo1().previewDisplayName("LineChartDemo1")
    }
}
