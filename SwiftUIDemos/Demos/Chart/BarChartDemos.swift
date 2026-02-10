//
//  BarChartDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/7/15.
//

import Charts
import SwiftUI

// MARK: BarChartDemo1

private struct ToyShape: Identifiable {
    var id = UUID()
    var color: String
    var type: String
    var count: Double
}

private var data: [ToyShape] = [
    .init(color: "Green", type: "Cube", count: 12),
    .init(color: "Purple", type: "Sphere", count: 20),
    .init(color: "Red", type: "Pyramid", count: 13)
]

// MARK: BarChartDemo1

/// https://developer.apple.com/documentation/charts/chart
struct BarChartDemo1: View {
    struct ValuePerCategory {
        var category: String
        var value: Double
    }

    let data: [ValuePerCategory] = [
        .init(category: "A", value: 5),
        .init(category: "B", value: 9),
        .init(category: "C", value: 7)
    ]

    var body: some View {
        VStack {
            GroupBox("BarChart - 使用 ForEach 初始化图表序列") {
                // Chart 是图表的容器
                Chart {
                    ForEach(data, id: \.category) { item in
                        // 如果想要呈现柱状图，使用 BarMark。
                        // 参数 x，y 指定 x，y 轴对应的数值，它们的类型均为 PlottableValue
                        // PlottableValue 表示可绘制的值，第一个参数是 labelKey，第二个是对应的值
                        // NOTE: 在 Preview 或模拟器中有时候轴上的标签不显示或显示不全，在真机上就可以完全显示 axis label
                        BarMark(
                            x: .value("Category", item.category),
                            y: .value("Value", item.value)
                        )
                    }
                }
            }

            GroupBox("BarChart - 直接通过 Chart 传入序列值") {
                Chart(data, id: \.category) { item in
                    BarMark(
                        x: .value("Category", item.category),
                        y: .value("Value", item.value)
                    )
                }
            }
        }
        .padding()
    }
}

// MARK: StackedBarChartDemo1

private var stackedBarData: [ToyShape] = [
    .init(color: "Green", type: "Cube", count: 12),
    .init(color: "Green", type: "Sphere", count: 20),
    .init(color: "Green", type: "Pyramid", count: 13),
    .init(color: "Purple", type: "Cube", count: 31),
    .init(color: "Purple", type: "Sphere", count: 21),
    .init(color: "Purple", type: "Pyramid", count: 41),
    .init(color: "Pink", type: "Cube", count: 13),
    .init(color: "Pink", type: "Sphere", count: 23),
    .init(color: "Pink", type: "Pyramid", count: 20),
    .init(color: "Yellow", type: "Cube", count: 13),
    .init(color: "Yellow", type: "Sphere", count: 21),
    .init(color: "Yellow", type: "Pyramid", count: 42)
]
/// 堆叠的 BarChart
struct StackedBarChartDemo1: View {
    var body: some View {
        VStack {
            Chart {
                ForEach(stackedBarData) { shape in
                    BarMark(
                        x: .value("Shape Type", shape.type),
                        y: .value("Total Count", shape.count)
                    )
                    .foregroundStyle(by: .value("Shape Color", shape.color))
                }
            }
            .chartForegroundStyleScale([
                "Green": .green,
                "Purple": .purple,
                "Pink": .pink,
                "Yellow": .yellow
            ])
        }
        .padding()
    }
}

struct BarChartDemos_Previews: PreviewProvider {
    static var previews: some View {
        BarChartDemo1().previewDisplayName("BarChartDemo1")
        StackedBarChartDemo1().previewDisplayName("StackedBarChartDemo1")
    }
}
