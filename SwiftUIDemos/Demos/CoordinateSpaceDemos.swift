//
//  CoordinateSpaceDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/29.
//

import SwiftUI

/// 了解 GeometryReader 中的框架和坐标。
///
/// SwiftUI 中的 GeometryReader 允许我们使用其 size 和 coordinates 坐标来确定子视图的布局，这是在 SwiftUI 中创建一些 “卓越效果” 的关键。
///
/// 在使用 时，您应该始终牢记 SwiftUI 的三步布局系统
///  - 父级为子级提议一个大小，
///  - 子级使用它来确定自己的大小，
///  - 父级使用它来适当地定位子级。
///
///  在最基本的用法中，GeometryReader让我们读取父级建议的大小，然后使用它来操作我们的视图,
///
///  我们可以 GeometryReader 使文本视图具有所有可用宽度的 90%
///
///  https://www.hackingwithswift.com/books/ios-swiftui/understanding-frames-and-coordinates-inside-geometryreader
struct CoordinateSpaceDemo1: View {
    var body: some View {
        // geo 参数来自 GeometryReader，它包含父级建议的尺寸（size）任何已应用的安全区域嵌入，以及一个读取帧值的方法，我们稍后再看。
        GeometryReader { geo in
            Text("Hello, World!")
                .frame(width: geo.size.width * 0.9)
                .background(.red)
        }
    }
}

struct CoordinateSpaceDemo1_1: View {
    var body: some View {
        VStack {
            GeometryReader { geo in
                Text("Hello, World!")
                    .frame(width: geo.size.width * 0.9, height: 40)
                    .background(.red)
            }

            // 我们可以看到该文本被推到了底部，因为 GeometryReader占用了屏幕所有剩余空间。
            Text("More text")
                .background(.blue)
        }
    }
}

struct CoordinateSpaceDemoxxx: View {
    struct OuterView: View {
        var body: some View {
            VStack {
                Text("Top")
                InnerView()
                    .background(.green)
                Text("Bottom")
            }
        }
    }

    /// 代码运行时的输出结果取决于您使用的设备，以下是我得到的结果：
    ///
    /// Global center: 191.33333333333331 x 440.604248046875
    /// Custom center: 191.33333333333331 x 381.604248046875
    /// Local center: 153.66666666666666 x 350.6284993489583
    ///
    /// 解释：
    /// - Global center: x 为 191，表示 GeometryReader 视图（橙色区域）的中心点距离屏幕左边缘 191 点。
    /// - Global center: y 为 440，表示 GeometryReader 视图的中心距离屏幕顶部边缘 430 点。
    /// - Custom center: x 为 191，表示 GeometryReader 视图的中心点距离名为 Custom 的自定义坐标空间（此例为 OuterView）的左边缘 191 点。由于 OuterView 是根视图，占据屏幕安全区域所有尺寸，所以它的左边缘和全局坐标系统的左边缘是一致的，所以这里的值和 Global center: x 一样都是 191（因为都是对于屏幕左边缘），但 y 为 381，比全局坐标系少了 59，这是因为全局坐标系是从屏幕最顶部开始算的，而 OuterView 坐标系的顶部是排除顶部 safeArea 之外的区域的。（iPhone 15 Pro 顶部占 59）
    /// - Local center: x 为 153.6666，表示 GeometryReader 视图的中心点在自身坐标系中 x 坐标为 153.666（因此可以得出橙色区域的宽度为 307）。
    struct InnerView: View {
        var body: some View {
            HStack {
                Text("Left")
                GeometryReader { geo in
                    Text("Center")
                        .background(.blue)
                        .onTapGesture {
                            print("Global center: \(geo.frame(in: .global).midX) x \(geo.frame(in: .global).midY)")
                            print("Custom center: \(geo.frame(in: .named("Custom")).midX) x \(geo.frame(in: .named("Custom")).midY)")
                            print("Local center: \(geo.frame(in: .local).midX) x \(geo.frame(in: .local).midY)")
                        }
                        // ✨ [(307.3333333333333, 701.2569986979166)]
                        ._print(geo.size)
                }
                .background(.orange)
                Text("Right")
            }
        }
    }

    var body: some View {
        OuterView()
            .background(.red)
            .coordinateSpace(name: "Custom")
    }
}

#Preview { CoordinateSpaceDemo1() }
#Preview { CoordinateSpaceDemo1_1() }
