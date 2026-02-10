//
//  FixedSizeDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/3.
//

import SwiftUI

/// 官网文档对于 fixedSize 的说明：
/// 在视图层次结构的布局过程中，每个父视图都会给它包含的每个子视图建议一个大小，如果子视图不需要固定大小，它可以接受并符合父视图提供的大小。
///
/// 例如，Text放置在明确大小的框架中的视图会换行并截断其字符串以保留在其父级的边界内
///
/// https://developer.apple.com/documentation/swiftui/view/fixedsize()
struct FixedSizeDemo1: View {
    var body: some View {
        // Text 没有使用 fixedSize(::) ，所以它是接受父视图建议的大小。
        // Text 会在横向空间排不下时自动换行，如果空间不足，Text 将会被截取（省略号表示）
        // 尝试将 width height 逐步分别调小看看情况
        Text("A single line of text, too long to fit in a box.")
            .frame(width: 200, height: 200) // 父视图给 Text 子视图一个建议的大小。
            .border(Color.gray)
    }
}

/// https://developer.apple.com/documentation/swiftui/view/fixedsize()
struct FixedSizeDemo1_1: View {
    var body: some View {
        Text("A single line of text, too long to fit in a box.")
            // 被修饰的视图（Text) 在两个维度上都保持其理想大小（ideal size）,
            // 这可能会导致视图超出父级的边界，这可能是也可能不是您想要的效果.
            // 无参数的 fixedSize() 等效于: fixedSize(horizontal: true, vertical: true), 可以这么理解：
            // 让子视图不接受父视图的建议大小，自己该需要多少空间就多少空间，超出父视图规定的 frame 边界也不管（我们可以通过 clip 来截取多余的部分）。
            // 官网解释是：您可以将其视为针对父视图向视图建议的视图大小创建反建议。
            // 要创建在水平或垂直维度上固定视图大小的视图，请参阅。fixedSize(horizontal:vertical:)
            .fixedSize()
            .frame(width: 200, height: 200) // 父视图给 Text 子视图一个建议的大小。
            .border(Color.gray)
    }
}

/// fixedSize 视图修改器的作用是：将此视图（被修饰的视图）固定为其理想大小。
///
/// https://swiftwithmajid.com/2020/04/29/the-magic-of-fixed-size-modifier-in-swiftui/
struct FixedSizeDemo2: View {
    var body: some View {
        Text("Very very very long text!") // 尝试模拟很长文本的渲染
            .font(.title)
            .frame(width: 100, height: 100, alignment: .center) // 限制可用空间，文本不适合可用空间，SwiftUI 布局系统决定截断它 （省略号表示）。
            .border(Color.red)
    }
}

/// 固定大小修饰符允许文本忽略框架并使用渲染内容所需的尽可能多的空间。通过在框架之外继续渲染，文本组件会简单地超出所提供的框架。您可以在框架修改器之后使用剪裁修改器来剪切所提供的矩形内的内容。
///
/// https://swiftwithmajid.com/2020/04/29/the-magic-of-fixed-size-modifier-in-swiftui/
struct FixedSizeDemo2_1: View {
    var body: some View {
        Text("Very very very long text!")
            .font(.title)
            // 这个没有任何参数的 fixedSize 允许被修饰内容在水平和垂直方向增长。
            // 还有一个 fixedSize(horizontal: vertical:) 修改器。
            .fixedSize() // 👈🏻 添加这个
            .frame(width: 100, height: 100, alignment: .center)
            .border(Color.red)
    }
}

/// https://swiftwithmajid.com/2020/04/29/the-magic-of-fixed-size-modifier-in-swiftui/
struct FixedSizeDemo2_2: View {
    var body: some View {
        VStack(spacing: 50) {
            Text("Very very very very very long text!")
                .font(.title)
                .fixedSize() // 👈🏻 添加这个
                .frame(width: 100, height: 100, alignment: .center)
                .border(Color.red)

            Divider()

            Text("Very very very very very long text!")
                .font(.title)
                .fixedSize(horizontal: false, vertical: true) // 👈🏻 添加这个
                .frame(width: 100, height: 100, alignment: .center)
                .border(Color.red)

            Divider()

            Text("Very very very very very long text!")
                .font(.title)
                .fixedSize(horizontal: true, vertical: false) // 👈🏻 添加这个
                .frame(width: 100, height: 100, alignment: .center)
                .border(Color.red)
        }
    }
}

/// 理解 fixedSize 的工作原理：
///
/// Swift 在给视图层次结构做布局时：
///  - 父 View 向子视图提供一个建议尺寸
///  - 子视图可以选择接受(默认），也可以不接受
///  事实上，视图可以通过几种不同的方式调整自己的大小：
/// - 他们可以扩张。
/// - 它们可以有一个理想的大小（即内在内容大小，就像 UIKit 中的那样）
/// - 他们可能已经有一个固定的尺寸。
///
/// https://www.swiftjectivec.com/swiftui-modifier-monday-fixedsize/
struct FixedSizeDemo3: View {
    var body: some View {
        VStack {
            // 父类给 Circle 一个建议的大小是横向占满空间，所以默认是它尽可能的大。
            Circle()
                .fill(Color.blue)

            Circle()
                .fill(Color.blue)
                .fixedSize() // 让 Circle 不接受父视图的建议尺寸，它自己决定就会显示一个很小的圆点。
        }
    }
}

/// https://www.swiftjectivec.com/swiftui-modifier-monday-fixedsize/
struct FixedSizeDemo4: View {
    var body: some View {
        VStack {
            // 父视图建议的宽度也是尽可能的宽，所以它显示的很宽。
            DatePicker("Pick a Date", selection: .constant(.now))

            // 不接受父类的建议尺寸，使用自己的理想尺寸，显示就会变紧凑了，因为宽度不再解释父类给的屏幕宽度，而是子类自己决定的。
            DatePicker("Pick a Date", selection: .constant(.now))
                .fixedSize()
        }
    }
}

// #Preview { FixedSizeDemo1() }
// #Preview { FixedSizeDemo1_1() }
//
// #Preview { FixedSizeDemo2() }
// #Preview { FixedSizeDemo2_1() }
// #Preview { FixedSizeDemo2_2() }

// #Preview { FixedSizeDemo3() }
#Preview { FixedSizeDemo4() }
