//
//  StepChartDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/7/15.
//

import Charts
import SwiftUI

struct StepCount: Identifiable {
    let id = UUID()
    let day: Date
    let steps: Int

    init(day: String, steps: Int) {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyyMMdd"

        self.day = formatter.date(from: day) ?? Date.distantPast
        self.steps = steps
    }

    var shortDay: String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "EEE"
        return dateFormatter.string(from: day)
    }
}

let previousWeek: [StepCount] = [
    StepCount(day: "20220710", steps: 15800),
    StepCount(day: "20220711", steps: 7300),
    StepCount(day: "20220712", steps: 8200),
    StepCount(day: "20220713", steps: 25600),
    StepCount(day: "20220714", steps: 16100),
    StepCount(day: "20220715", steps: 16500),
    StepCount(day: "20220716", steps: 3200)
]

let currentWeek: [StepCount] = [
    StepCount(day: "20220717", steps: 4200),
    StepCount(day: "20220718", steps: 15000),
    StepCount(day: "20220719", steps: 2800),
    StepCount(day: "20220720", steps: 10800),
    StepCount(day: "20220721", steps: 5300),
    StepCount(day: "20220722", steps: 10400),
    StepCount(day: "20220723", steps: 4000)
]

/// 不同类型的图表集中展示
/// https://zhuanlan.zhihu.com/p/601724948
struct StepChartDemo1: View {
    var body: some View {
        ScrollView {
            VStack {
                GroupBox("Line Chart - Step Count") {
                    Chart(currentWeek) {
                        LineMark(
                            x: .value("weekday", $0.day, unit: Calendar.Component.day),
                            y: .value("steps", $0.steps)
                        )
                    }
                }

                GroupBox("Bar Chart - Step Count (Vertical, Default)") {
                    Chart(currentWeek) {
                        BarMark(
                            x: .value("weekday", $0.day, unit: Calendar.Component.day),
                            y: .value("steps", $0.steps)
                        )
                    }
                }

                GroupBox("Bar Chart - Step Count (Horizontal)") {
                    Chart(currentWeek) {
                        BarMark(
                            x: .value("steps", $0.steps),
                            y: .value("weekday", $0.day, unit: Calendar.Component.day)
                        )
                    }
                }

                GroupBox("Point Chart - Step Count") {
                    Chart(currentWeek) {
                        PointMark(
                            x: .value("weekday", $0.day, unit: Calendar.Component.day),
                            y: .value("steps", $0.steps)
                        )
                    }
                }

                GroupBox("Rectangle Chart - Step count") {
                    Chart(currentWeek) {
                        RectangleMark(
                            x: .value("Week Day", $0.day, unit: .day),
                            y: .value("Step Count", $0.steps)
                        )
                    }
                }

                GroupBox("Area Chart - Step count") {
                    Chart(currentWeek) {
                        AreaMark(
                            x: .value("Week Day", $0.day, unit: .day),
                            y: .value("Step Count", $0.steps)
                        )
                    }
                }
            }
            .padding()
        }
    }
}

/// 为折线图添加多个序列
/// 折线图是比较两个不同系列数据的好方法
struct StepChartDemo2: View {
    var body: some View {
        VStack {
            GroupBox("Line Chart - Daily Step Count") {
                Chart {
                    ForEach(currentWeek) {
                        LineMark(
                            x: .value("Week Day", $0.shortDay),
                            y: .value("Step Count", $0.steps),
                            series: .value("Week", "Current Week")
                        )
                    }
                    
                    ForEach(previousWeek) {
                        LineMark(
                            x: .value("Week Day", $0.shortDay),
                            y: .value("Step Count", $0.steps),
                            series: .value("Week", "Last Week")
                        )
                        .foregroundStyle(.red)
                    }
                }
            }
        }
    }
}

struct StepChartDemos_Previews: PreviewProvider {
    static var previews: some View {
        StepChartDemo1().previewDisplayName("StepChartDemo1")
        StepChartDemo2().previewDisplayName("StepChartDemo2")
    }
}
