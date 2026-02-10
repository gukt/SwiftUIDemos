//
//  EnvironmentDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/29.
//

import SwiftUI

/// @Environment(\.horizontalSizeClass) 和 @Environment(\.verticalSizeClass)
///
/// 从环境变量中读取的 horizontalSizeClass 和 verticalSizeClass 类型均为 UserInterfaceSizeClass。
///
/// UserInterfaceSizeClass 是一个枚举值，有 2 个值：
/// - compact: 紧凑
/// - regular: 正常
///
/// 系统内建的若干视图都会自动根据 size class 来改变它们的行为外观。例如：NavigationView 会在 size class 为 regular 时显示为多列，而在 size class 为 compact 时显示为单列。我们也可以通过从环境变量中读取 size class 来改变我们自定义视图的外观，如果我们打算这么做，我们应该在 App 运行时处理 size class 的更改，因为设备的方向可能会在运行是发生变化（横屏竖屏切换）
///
/// iOS 预览测试结果：
struct EnvironmentDemo1: View {
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass

    var body: some View {
        // 在 iPhone 15 Pro 竖屏预览状态下
        // 竖屏输出结果：
        // horizontalSizeClass: Optional(SwiftUI.UserInterfaceSizeClass.compact)
        // verticalSizeClass: Optional(SwiftUI.UserInterfaceSizeClass.regular)
        // 当切换到横屏时，输出：
        // horizontalSizeClass: Optional(SwiftUI.UserInterfaceSizeClass.compact)
        // verticalSizeClass: Optional(SwiftUI.UserInterfaceSizeClass.compact)
        //
        // iPad 12.9-inch:
        // 竖屏：
        // horizontalSizeClass: Optional(SwiftUI.UserInterfaceSizeClass.regular)
        // verticalSizeClass: Optional(SwiftUI.UserInterfaceSizeClass.regular)
        // 横屏：
        // horizontalSizeClass: Optional(SwiftUI.UserInterfaceSizeClass.regular)
        // verticalSizeClass: Optional(SwiftUI.UserInterfaceSizeClass.regular)
        //
        // 总结：
        // 1. 在 iPhone 中:
        //  - 竖屏状态下：horizontalSizeClass 为 compact，verticalSizeClass 为 regular
        //  - 横屏状态下，horizontalSizeClass 和 verticalSizeClass 均为 compact
        // 1. 在 iPad 中，无论横屏还是竖屏，horizontalSizeClass 和 verticalSizeClass 都是 regular
        // 2. 在 watchOS 中，horizontalSizeClass 和 verticalSizeClass 总是 compact （来自官方文档）
        // 2. 在 macOS 或 tvOS 中，horizontalSizeClass 和 verticalSizeClass 总是 regular（来自官方文档）
        print("horizontalSizeClass:", horizontalSizeClass.debugDescription)
        print("verticalSizeClass:", verticalSizeClass.debugDescription)

        return Text("请切换预览然后查看打印日志")
    }
}

/// @Environment(\.dynamicTypeSize)
///
/// 关于 Dynamic Type Size 的概念，请参考 Apple 设计指南：https://developer.apple.com/design/human-interface-guidelines/typography#iOS-iPadOS-Dynamic-Type-sizes
struct EnvironmentDemo2: View {
    @Environment(\.dynamicTypeSize) var dynamicTypeSize

    var body: some View {
        // iPhone 15 pro:
        // dynamicTypeSize: large
        print("dynamicTypeSize: \(dynamicTypeSize)")
        return Text("Hello")
    }
}

#Preview { EnvironmentDemo1() }
#Preview { EnvironmentDemo2() }
