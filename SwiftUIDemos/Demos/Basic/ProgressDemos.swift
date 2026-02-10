//
//  ProgressDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/1.
//

import SwiftUI

// MARK: - ProgressDemo1

/// 进度条的各种展示形式
///
/// See also:
/// - https://developer.apple.com/documentation/swiftui/progressview
struct ProgressDemo1: View {
    @State private var progress = 0.1
    let workoutDateRange = Date() ... Date().addingTimeInterval(1 * 60)

    struct PinkBorderedProgressViewStyle: ProgressViewStyle {
        func makeBody(configuration: Configuration) -> some View {
            ProgressView(configuration)
                .padding(4)
                .border(.pink, width: 3)
                .cornerRadius(4)
        }
    }

    var body: some View {
        VStack {
            // 如果要显示一个有确定进度的进度条，请指定 value 参数，默认为 0，最大 1.0
            // 该进度条样式为横向的 bar
            ProgressView(value: progress)
            Button("Add progress value") {
                progress += 0.1
            }
            // 如果不提供 value 参数，则显示转菊花
            ProgressView()

            // 您还可以创建一个包含封闭Date值范围的进度视图。
            // 只要当前日期在范围内，进度视图就会自动更新，在接近范围末尾时填充或耗尽进度视图。
            // 以下示例显示了一个 1 分钟计时器，其开始时间是进度视图的初始化时间：
            ProgressView(timerInterval: workoutDateRange) {
                Text("Workout")
            }

            Group {
                ProgressView(value: 0.25) { Text("25% progress") }
                ProgressView(value: 0.75) { Text("75% progress") }
            }
            .progressViewStyle(PinkBorderedProgressViewStyle())

            ProgressView(value: progress)
                // 可以套一个背景色，但是不能设置前景色
                //                .background(.blue)
                // 在 macOS 以外的平台上，圆形样式可能会显示为不确定的指示符。
                // iOS 上显示的是菊花（同前面的 ProgressView() 显示的效果）
                // .progressViewStyle(.circular)
                // 如果要同时设定请景色，请这样设置，
                // NOTE: 应用 foregroundColor 无效。
                .progressViewStyle(CircularProgressViewStyle(tint: .blue))
        }
        .padding()
    }
}

// MARK: - Previews

#Preview {
    ProgressDemo1()
}
