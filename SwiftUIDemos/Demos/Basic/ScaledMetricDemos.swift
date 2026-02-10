//
//  ScaledMetricDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/6.
//

import SwiftUI

/// SwiftUI 为我们提供了@ScaledMetric属性包装器来定义应根据用户的动态类型设置自动缩放的数字。
///
/// 在最基本的用法中，您为属性指定一个默认值，然后 @ScaledMetric 完成其余的工作。
///
/// 请在 Preview Canvas 中打开 Dynamic Type Viriants 查看效果
/// https://www.hackingwithswift.com/quick-start/swiftui/what-is-the-scaledmetric-property-wrapper
struct ScaledMetricDemo1: View {
    @ScaledMetric var imageSize = 100.0

    var body: some View {
        Image(systemName: "cloud.sun.bolt.fill")
            .resizable()
            .frame(width: imageSize, height: imageSize)
    }
}

struct ScaledMetricDemo2: View {
    @ScaledMetric(relativeTo: .largeTitle) var spacing = 16.0

    @ViewBuilder
    var hello: some View {
        var hello = AttributedString("Hello")
        Text(hello)
    }

    @ViewBuilder
    var icon: Text {
        var icon = Text("\(Image(systemName: "trash.square.fill"))")
        icon
    }

    var body: some View {
        List {
            Label("分享给朋友...", systemImage: "trash.square.fill")
                .border(.red)
                .imageScale(.small)

            HStack(spacing: spacing) {
                Image(systemName: "trash.square.fill")
                    .foregroundStyle(Color.accentColor)
                    .imageScale(.large)
                    .padding(.leading, 1.5)
//                    .padding(.trailing, spacing)
                Text("分享给朋友...")
            }
            .border(.blue)
            .imageScale(.small)

            Label("分享给朋友...", systemImage: "trash.square.fill")
                .border(.red)
                .imageScale(.small)
        }
    }
}

#Preview { ScaledMetricDemo1() }
#Preview { ScaledMetricDemo2() }
