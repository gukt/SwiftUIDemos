//
//  CustomizingChartAxesDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/7/14.
//

import Charts
import SwiftUI

private struct BatteryData {
    let date: Date
    let level: Double

    init(date: String, level: Double) {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"

        self.date = dateFormatter.date(from: date) ?? Date.distantPast
        self.level = level
    }

    // BatteryData 实例数组
    static let data: [BatteryData] = [
        BatteryData(date: "2023-07-13 00:00:00", level: 49),
        BatteryData(date: "2023-07-13 00:30:00", level: 47),
        BatteryData(date: "2023-07-13 01:00:00", level: 46),
        BatteryData(date: "2023-07-13 01:30:00", level: 44),
        BatteryData(date: "2023-07-13 02:00:00", level: 43),
        BatteryData(date: "2023-07-13 02:30:00", level: 42),
        BatteryData(date: "2023-07-13 03:00:00", level: 40),
        BatteryData(date: "2023-07-13 03:30:00", level: 38),
        BatteryData(date: "2023-07-13 04:00:00", level: 36),
        BatteryData(date: "2023-07-13 04:30:00", level: 35),
        BatteryData(date: "2023-07-13 05:00:00", level: 34),
        BatteryData(date: "2023-07-13 05:30:00", level: 31),
        BatteryData(date: "2023-07-13 06:00:00", level: 30),
        BatteryData(date: "2023-07-13 06:30:00", level: 28),
        BatteryData(date: "2023-07-13 07:00:00", level: 26),
        BatteryData(date: "2023-07-13 07:30:00", level: 24),
        BatteryData(date: "2023-07-13 08:00:00", level: 23),
        BatteryData(date: "2023-07-13 08:30:00", level: 22),
        BatteryData(date: "2023-07-13 09:00:00", level: 21),
        BatteryData(date: "2023-07-13 09:30:00", level: 18),
        BatteryData(date: "2023-07-13 10:00:00", level: 18),
        BatteryData(date: "2023-07-13 10:30:00", level: 18),
        BatteryData(date: "2023-07-13 11:00:00", level: 17),
        BatteryData(date: "2023-07-13 11:30:00", level: 17),
        BatteryData(date: "2023-07-13 12:00:00", level: 16),
        BatteryData(date: "2023-07-13 12:30:00", level: 16),
        BatteryData(date: "2023-07-13 13:00:00", level: 16),
        BatteryData(date: "2023-07-13 13:30:00", level: 15),
        BatteryData(date: "2023-07-13 14:00:00", level: 15),
        BatteryData(date: "2023-07-13 14:30:00", level: 14),
        BatteryData(date: "2023-07-13 15:00:00", level: 14),
        BatteryData(date: "2023-07-13 15:30:00", level: 14),
        BatteryData(date: "2023-07-13 16:00:00", level: 12),
        BatteryData(date: "2023-07-13 16:30:00", level: 12),
        BatteryData(date: "2023-07-13 17:00:00", level: 11),
        BatteryData(date: "2023-07-13 17:30:00", level: 11),
        BatteryData(date: "2023-07-13 18:00:00", level: 10),
        BatteryData(date: "2023-07-13 18:30:00", level: 9),
        BatteryData(date: "2023-07-13 19:00:00", level: 9),
        BatteryData(date: "2023-07-13 19:30:00", level: 8),
        BatteryData(date: "2023-07-13 20:00:00", level: 8),
        BatteryData(date: "2023-07-13 20:30:00", level: 8),
        BatteryData(date: "2023-07-13 21:00:00", level: 7),
        BatteryData(date: "2023-07-13 21:30:00", level: 6),
        BatteryData(date: "2023-07-13 22:00:00", level: 6),
        BatteryData(date: "2023-07-13 22:30:00", level: 5),
        BatteryData(date: "2023-07-13 23:00:00", level: 4),
        BatteryData(date: "2023-07-13 23:30:00", level: 4),
        BatteryData(date: "2023-07-13 23:59:00", level: 4)
    ]
}

@ViewBuilder func makeBatteryBarChart() -> some View {
    Chart(BatteryData.data, id: \.date) {
        // 使用柱状标记（BarMark）来表示每一个值
        BarMark(
            // Create one bar for every 1800 seconds (30 minutes).
            // 每隔 1800 秒（30 分钟）创建一根柱子，表示当时的电量
            x: .value("Time", $0.date ..< $0.date.advanced(by: 1800)),
            y: .value("Battery Level", $0.level)
        )
        // 指定柱子的颜色为绿色
        .foregroundStyle(.green)
    }
}

/// 演示自定义轴配置
///
/// NOTE：X，Y 轴的显示在真机上正常，在 Preview 中不显示或显示不全
/// https://developer.apple.com/documentation/charts/customizing-axes-in-swift-charts
struct CustomizingChartAxesDemo1: View {
    var body: some View {
        ScrollView {
            VStack {
                Group {
                    Section("Default chart style") {
                        // Swift Charts 会根据我们提供的值自动地配置轴的显示，这样很方便。
                        // 本例中，由于最大值为 49，Swift Chart 会自动将 Y 轴的刻度设置为 4 条网格线，分别为：0，20，40，60
                        // X 轴上，显示：0 时，6 时，12 时，18 时
                        // 但有点场景中，我们需要自定义轴的显示，比如：
                        // 电量一般在 0-100 的区间范围内，为了可以更清晰地比较数据，
                        // 所以我们希望在 Y 轴上的最大显示刻度为 100，请看下例
                        makeBatteryBarChart()
                    }

                    Section("Set the domain of an axis") {
                        // 使用 chartYScale modifier 指定 Y 轴的刻度
                        // 这里指定的是 [0, 100] 刻度区间
                        makeBatteryBarChart()
                            .chartYScale(domain: [0, 100])
                    }

                    Section("Set the axis marks with value array") {
                        // Swift Chart 会自动选择默认个数的网格线（网格线是指水平和垂直显示的那些灰色的线）
                        makeBatteryBarChart()
                            // Try it: 去掉这里的 Y 轴刻度区间设定，看看效果,
                            // 会发现，下面的指定的 3 条网格线的前提是要先确定刻度区间是多少，如果不指定，则使用 Charts 默认选择的刻度区间作为基准，然后平分为 3 条网格线
                            .chartYScale(domain: [0, 100])
                            // 如果我们想指定不同数量的网格线，可以使用 chartYAxis(content:) modifier
                            .chartYAxis {
                                // 这里指定了 Y 轴上显示三条网格线（包括最底部和最顶部的），即：0，50，100
                                // NOTE: 框架使用的值的实际数量可能与请求的值不同。
                                // 例如，如果在上面的示例中请求四个值，则框架使用五个值来避免显示小数标签。
                                // Try it: 修改为 4 看看效果，是不是实际上显示了 5 条网格线
                                AxisMarks(values: .automatic(desiredCount: 3))
                            }
                    }

                    Section("Set the grid line with value array") {
                        // 还可以通过传入 “刻度值数组” 来指定网格线的位置与个数
                        // NOTE: 和上例相比较，这里不用设定 Y 轴的刻度区间了，因为下面的 values 数组中已经确定了
                        makeBatteryBarChart()
                            .chartYAxis {
                                AxisMarks(values: [0, 50, 60, 70, 100])
                            }
                    }

                    Section("Format values") {
                        // 我们可以通过对轴上显示的值进行格式化，以便更清晰地表达
                        // 本例中，我们将 Y 轴上显示的标签都显示为 “百分比”
                        makeBatteryBarChart()
                            .chartYAxis {
                                AxisMarks(
                                    format: Decimal.FormatStyle.Percent.percent.scale(1),
                                    values: [0, 50, 100]
                                )
                            }
                    }

                    Section("Compose axis marks") {
                        // 我们可以添加更多的刻度，并且希望有的刻度只显示网格线不显示 label
                        // 使用两个单独的 AxisMarks 实例分别呈现网格线和标签:
                        makeBatteryBarChart()
                            // 使用 chartYAxis 对 Y 轴进行自定义显示
                            // 本例分别使用了两个独立的 AxisMarks 对网格线的显示以及值的显示进行定制
                            // 在 0，25，50，75，100 刻度上显示网格线，但是仅在 0，50，100 刻度上显示值
                            .chartYAxis {
                                // 呈现网格线和数值
                                AxisMarks(
                                    values: [0, 50, 100]
                                ) {
                                    // 格式化 value label
                                    AxisValueLabel(format: Decimal.FormatStyle.Percent.percent.scale(1))
                                }

                                // 仅呈现网格线，不显示数值
                                // NOTE: 此例是分别提供两个 AxisMarks，一个用于指示在哪些刻度上仅显示网格线，哪些刻度上呈现网格线和数值
                                AxisMarks(
                                    values: [0, 25, 50, 75, 100]
                                ) {
                                    AxisGridLine()
                                }
                            }
                    }

                    Section("Conditionally format labels") {
                        makeBatteryBarChart()
                            .chartYAxis(content: {
                                AxisMarks(values: [0, 100])
                            })
                            // 自定义 X 轴的显示
                            .chartXAxis {
                                AxisMarks(values: .stride(by: .hour, count: 3)) { value in
                                    if let date = value.as(Date.self) {
                                        let hour = Calendar.current.component(.hour, from: date)
                                        switch hour {
                                            case 0, 12:
                                                AxisValueLabel(format: .dateTime.hour())
                                            default:
                                                AxisValueLabel(format: .dateTime.hour(.defaultDigits(amPM: .omitted)))
                                        }
                                        AxisGridLine()
                                        AxisTick()
                                    }
                                }
                            }
                    }

                    Section("Style grid lines and ticks") {
                        makeBatteryBarChart()
                            .chartYAxis(content: {
                                AxisMarks(values: [0, 100])
                            })
                            // 自定义 X 轴的显示
                            .chartXAxis {
                                AxisMarks(values: .stride(by: .hour, count: 3)) { value in
                                    if let date = value.as(Date.self) {
                                        let hour = Calendar.current.component(.hour, from: date)
                                        AxisValueLabel {
                                            VStack(alignment: .leading) {
                                                switch hour {
                                                    case 0, 12:
                                                        Text(date, format: .dateTime.hour())
                                                    default:
                                                        Text(date, format: .dateTime.hour(.defaultDigits(amPM: .omitted)))
                                                }
                                                if value.index == 0 || hour == 0 {
                                                    Text(date, format: .dateTime.month().day())
                                                }
                                            }
                                        }

                                        if hour == 0 {
                                            AxisGridLine(stroke: StrokeStyle(lineWidth: 0.5))
                                            AxisTick(stroke: StrokeStyle(lineWidth: 0.5))
                                        } else {
                                            AxisGridLine()
                                            AxisTick()
                                        }
                                    }
                                }
                            }
                    }
                }
            }
            .padding()
        }
    }
}

struct CustomizingChratAxisMarksDemo1: View {
    var body: some View {
        makeBatteryBarChart()
//            .chartXAxis {
//                AxisMarks(preset: AxisMarkPreset.automatic)
//            }
    }
}

struct CustomizingChartAxesDemos_Previews: PreviewProvider {
    static var previews: some View {
        CustomizingChartAxesDemo1().previewDisplayName("CustomizingChartAxesDemo1")
//        CustomizingChratAxisMarksDemo1().previewDisplayName("CustomizingChratAxisMarksDemo1")
    }
}
