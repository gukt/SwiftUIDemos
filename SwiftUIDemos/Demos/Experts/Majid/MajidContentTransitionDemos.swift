//
//  MajidContentTransitionDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/7/1.
//

import SwiftUI

// MARK: - MajidContentTransitionDemo1

// 视图转换可以从 SwiftUI 框架的最初版本中获得。每当视图被移除或添加到视图层次结构中时，框架都可以应用特定的转换。SwiftUI 框架的最新迭代为我们带来了一种称为内容转换 (content transition) 的新型转换。它允许我们在视图内容发生变化时对其应用特定的转换。

/// 之前，SwiftUI 不支持在文本内容上进行动画过渡，如果文本内容发生变化，就会立即变化，没有可视化的效果。
/// 在 iOS 15 上运行时，将不会有 “content transition” 动画过渡效果。
/// 但幸运的是，现在我们可以看到内容变更也有都过渡效果了。
///
/// https://swiftwithmajid.com/2022/08/02/content-transition-in-swiftui/
struct MajidContentTransitionDemo1: View {
    @State private var flag = false

    var body: some View {
        VStack {
            Text(verbatim: "1000")
                .fontWeight(flag ? .black : .light)
                .font(flag ? .largeTitle : .title)
                .foregroundColor(flag ? .green : .blue)
        }
        .onTapGesture {
            withAnimation(.default.speed(5)) {
                flag.toggle()
            }
        }
    }
}

// MARK: - MajidContentTransitionDemo2

struct MajidContentTransitionDemo2: View {
    @State private var flag = false

    var body: some View {
        VStack {
            Text(verbatim: "1000")
                .fontWeight(flag ? .black : .light)
                .foregroundColor(flag ? .yellow : .red)
        }
        // 使用 contentTransition 允许我们指定内容过渡时使用的 transaction
        // 我们这里使用 interpolate 过渡，因为 transaction 影响文本的大小以及颜色。
        // ContentTransition 有以下一些（具体见文档）：
        // identify - 内容更改不应该动画
        // interpolate - 插值过渡，比如本例中，可以很好的变换文字大小和颜色过渡的插值
        // opacity - 淡入淡出，旧的淡出，新的内容淡入，仔细观察效果会发现：旧的文本淡出过程中大小和颜色并没有改变，新的内容同时淡入，颜色和大小也没有过渡效果
        // numericText - 专门针对数字的过渡
        .contentTransition(.interpolate) // 👈🏻 Add this
        .onTapGesture {
            withAnimation(.default.speed(0.1)) {
                flag.toggle()
            }
        }
    }
}

// MARK: - MajidContentTransitionDemo3

struct MajidContentTransitionDemo3: View {
    @State private var flag = false

    var body: some View {
        VStack {
            Text(verbatim: "1000")
                .fontWeight(flag ? .black : .light)
                .foregroundColor(flag ? .yellow : .red)
        }
        // 这里我们使用了 opacity 作为内容过渡的效果
        // 观察效果：
        // - 旧的文本内容: 只有慢慢变的不透明，但它的大小和颜色并没有插值过渡
        // - 新的文本内容：淡入，但一开始大小和颜色就和最终的一样，没有在文本大小和颜色上有过渡效果
        .contentTransition(.opacity) // 👈🏻 Add this
        .onTapGesture {
            withAnimation(.default.speed(0.1)) {
                flag.toggle()
            }
        }
    }
}

// MARK: - MajidContentTransitionDemo4

struct MajidContentTransitionDemo4: View {
    @State private var number = "99"

    var body: some View {
        Text(verbatim: number)
            .font(.system(size: 36))
            // 指定为数字文本过渡效果
            // 类似于 opacity 效果，旧内容淡出，新内容淡入
            // 不同的是：如果某些数字位没有发生变化，那些没有变化的数字位就会不应用过渡，只会对变化的数字位进行淡入淡出过渡
            .contentTransition(.numericText()) // 👈🏻 Add this
            .onTapGesture {
                withAnimation(.default.speed(0.2)) {
                    number = String(Int.random(in: 100 ... 200))
                }
            }
    }
}

// MARK: - MajidContentTransitionDemo5

struct MajidContentTransitionDemo5: View {
    @State private var flag = false
    // 可以通过从环境变量中读取 contentTransition 来决定使用哪个 transition 应用到内容过渡
    @Environment(\.contentTransition) private var transition

    var body: some View {
        VStack {
            Text(verbatim: "1000")
                .fontWeight(flag ? .black : .light)
                .foregroundColor(flag ? .yellow : .red)
        }
        // 还有一个与内容转换相关的 Environment Key，它允许我们通过将转换内容包装到绘图组（Drawing Group）中来控制何时需要使用 GPU 加速的渲染。
        .environment(\.contentTransitionAddsDrawingGroup, true)
        // 该 transition 是从环境中读取的
        .contentTransition(transition)
        .onTapGesture {
            withAnimation(.default.speed(0.1)) {
                flag.toggle()
            }
        }
    }
}

// MARK: - Previews

struct MajidContentTransitionDemos_Previews: PreviewProvider {
    static var previews: some View {
        MajidContentTransitionDemo1().previewDisplayName("demo1")
        MajidContentTransitionDemo2().previewDisplayName("demo2")
        MajidContentTransitionDemo3().previewDisplayName("demo3")
        MajidContentTransitionDemo4().previewDisplayName("demo4")
        MajidContentTransitionDemo5()
            .environment(\.contentTransition, .interpolate)
            .previewDisplayName("demo5")
    }
}
