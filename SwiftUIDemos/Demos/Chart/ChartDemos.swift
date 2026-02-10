//
//  ChartDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/7/12.
//

import Charts
import SwiftUI

private struct ToyShape: Identifiable {
    var id = UUID()
    var color: String
    var type: String
    var count: Double
}

private var data: [ToyShape] = [
    .init(color: "Green", type: "Cube", count: 12),
    .init(color: "Blue", type: "Sphere", count: 20),
    .init(color: "Purple", type: "Pyramid", count: 13)
]

struct SimpleBarChartDemo: View {
    var body: some View {
        ScrollView {
            VStack {
                GroupBox("手动指定多个 BarMark") {
                    Chart {
                        BarMark(
                            x: .value("Shape Type", data[0].type),
                            y: .value("Total Count", data[0].count)
                        )
                        BarMark(
                            x: .value("Shape Type", data[1].type),
                            y: .value("Total Count", data[1].count)
                        )
                        BarMark(
                            x: .value("Shape Type", data[2].type),
                            y: .value("Total Count", data[2].count)
                        )
                    }
                }

                GroupBox("使用 ForEach 显示多个序列") {
                    Chart {
                        ForEach(data) { shape in
                            BarMark(
                                x: .value("Shape Type", shape.type),
                                y: .value("Total Count", shape.count)
                            )
                        }
                    }
                }

                GroupBox("通过 Chart 传入参数指定多个序列") {
                    Chart(data) { shape in
                        BarMark(
                            x: .value("Shape Type", shape.type),
                            y: .value("Total Count", shape.count)
                        )
                    }
                }
            }
            .padding()
        }
    }
}

struct BarChartBarWidthDemo: View {
    var body: some View {
        VStack {
            Chart(data) { shape in
                BarMark(
                    x: .value("Shape Type", shape.type),
                    y: .value("Total Count", shape.count),

                    // 可以使用 width 指定柱子的宽度（粗细），默认为 automatic
                    width: MarkDimension.automatic

//                    // 使用 fixed 指定柱子的宽度（粗细）
//                    // NOTE：即便是水平方向的柱状图，也是通过 width 指定柱子的宽度（粗细）
//                    width: MarkDimension.fixed(1)

//                    // 指定柱子和两侧边缘的间距，实际的柱子宽度为网格单元尺寸减去两侧边缘的间距
//                    width: MarkDimension.inset(20)

//                    // 指定柱子的宽度为网格单元尺寸的倍率，0.5 表示网格单元尺寸的一半
//                    width: MarkDimension.ratio(0.5)

//                    // 也可以使用 MarkDimension 构造函数来指定宽度
//                    width: MarkDimension.init(floatLiteral: 0.5)
                )
            }
        }
    }
}

/// 通过 foregroundStyle modifier 更改样式
struct ChartForegroundStyleDemo1: View {
    var body: some View {
        VStack {
            GroupBox("设置 Chart Content 前景样式") {
                Chart(data) { shape in
                    BarMark(
                        x: .value("Shape Type", shape.type),
                        y: .value("Total Count", shape.count)
                    )
                    // foregroundStyle 用以设置 Chart Content 的前景样式
                    // 可以在 BarMark, LineMark 等 *Mark 上调用 foregroundStyle，针对的是被修饰的 Mark
                    .foregroundStyle(.purple)
                }
                // 也可以在 Chart 上调用 foregroundStyle，针对的是所有 Marks
                // NOTE：如果同时定义多个，子 View 上定义的 Style 优先级高于父级指定的 Style
                .foregroundStyle(.cyan)
            }

            GroupBox("设置 Chart Content 前景样式") {
                Chart(data) { shape in
                    RectangleMark(
                        x: .value("Shape Type", shape.type),
                        y: .value("Total Count", shape.count)
                    )
                }
                .foregroundStyle(.red)
            }

            GroupBox("设置 Chart Content 前景样式 - 渐变") {
                Chart(data) { shape in
                    BarMark(
                        x: .value("Shape Type", shape.type),
                        y: .value("Total Count", shape.count)
                    )
                    // foregroundStyle 传入的是 ShapeStyle，所以除了样色以外，还能填充更多的样式
                    .foregroundStyle(.linearGradient(
                        colors: [.blue, .cyan],
                        startPoint: .top,
                        endPoint: .bottom
                    ))
                }
            }

            GroupBox("设置 Chart Content 前景样式 - 4") {
                Chart(data) { shape in
                    BarMark(
                        x: .value("Shape Type", shape.type),
                        y: .value("Total Count", shape.count)
                    )
                    // foregroundStyle(by:) 需要配合 chartForegroundStyleScale modifier 指定具体的颜色。shape.color 实际上只是字符串。
                    .foregroundStyle(by: .value("Shape Color", shape.color))
                }
                .chartForegroundStyleScale([
                    "Green": .green,
                    "Blue": .blue,
                    "Purple": .purple
                ])
            }
        }
    }
}

struct ChartDemo1: View {
    var body: some View {
        Chart(data) { shape in
            BarMark(
                x: .value("Shape Type", shape.type),
                y: .value("Total Count", shape.count)
            )
        }
        .chartXAxisLabel {
            Text("Position (meters)")
        }
    }
}

struct ChartDemos_Previews: PreviewProvider {
    static var previews: some View {
//        SimpleBarChartDemo().previewDisplayName("SimpleBarChartDemo")
//        BarChartBarWidthDemo().previewDisplayName("BarChartBarWidthDemo")

        ChartDemo1().previewDisplayName("ChartDemo1")

        ChartForegroundStyleDemo1().previewDisplayName("ChartForegroundStyleDemo1")
    }
}
