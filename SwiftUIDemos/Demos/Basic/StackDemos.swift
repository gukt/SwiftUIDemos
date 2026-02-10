//
//  StackDemos.swift
//  AppSample
//
//  Created by ktgu on 2023/6/4.
//  Copyright © 2023 Apple. All rights reserved.
//

import SwiftUI

// MARK: - StackDemo1

struct StackDemo1: View {
    var body: some View {
        // 此处的 alignment 是用来控制内部子视图的水平方向上对齐方式的
        VStack(alignment: .leading) {
            ForEach(1 ... 10, id: \.self) {
                Text("Item \($0)")
            }
        }
//        .frame(width:200)
        .border(.green)
        // 这里的 alignment 是用来控制内部子视图（此处为 VStack）在 frame 中的对齐方式的，默认 center。
    .frame(width: 300, height: 500, alignment: .leading)
        .padding()
        .border(.purple)
    }
}

// MARK: - StackDemo2

/// 使用 VStack、HStack、ZStack 构建复杂的布局，配合使用 Spacer 占位
/// https://developer.apple.com/documentation/swiftui/building-layouts-with-stack-views
struct StackDemo2: View {
    var body: some View {
        ZStack(alignment: .bottom) {
            Image("water-wheel")
                .resizable()
                .aspectRatio(contentMode: .fit)
            HStack {
                VStack(alignment: .leading) {
                    Text("Rachael Chiseck")
                        .font(.headline)
                    Text("Chief Executive Officer")
                        .font(.subheadline)
                }
                // 填充主轴剩余空间，这样 HStack 就会占满宽度，否则 HStack 宽度由内部子视图决定。
                Spacer()
            }
            // 效果类似于 CSS 中的在 VStack 上设置 margin，习惯了 CSS 的理解上可能有些错觉。
            // 只是因为 SwiftUI 在渲染时， padding 视图是 HStack 的父视图。
            // 可以加个 border 看看 HStack 的实际边界。
            .padding()
            .foregroundColor(.primary)
            .background(Color.primary.colorInvert().opacity(0.75))
        }
    }
}

// MARK: - StackDemo3

/// 这是对 StackDemo2 的改写的另一种实现方式。
/// 在 StackDemo2 中使用了 3 个 Stack，此例只使用了 2 个
/// 很多时候，我们可以使用 background 或 overlay modifier 来取代 ZStack 以实现同样的效果。
/// 因为 background view 会放在被修饰 view 的底部；而 overlay 会位于被修饰 view 的上层
/// 这种方式会增加视图层级深度（depth）
/// 至于选择哪一种方式实现:
/// - If your layout has one dominant view that defines the size of the layout, use the overlay(_:alignment:) or background(_:alignment:) view modifier on that view.
/// 2. If you want the final view size to come from an aggregation of all the contained views, use a ZStack.
/// See also:
/// - https://developer.apple.com/documentation/swiftui/building-layouts-with-stack-views
struct StackDemo3: View {
    var body: some View {
        Image("water-wheel")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .overlay(
                // 这个原来和 Image 平级的，位于 ZStack 中的 View 被作为 overlay 的参数移到这里来了
                HStack {
                    VStack(alignment: .leading) {
                        Text("Rachael Chiseck")
                            .font(.headline)
                        Text("Chief Executive Officer")
                            .font(.subheadline)
                    }
                    Spacer()
                }
                .padding()
                .foregroundColor(.primary)
                .background(Color.primary.colorInvert().opacity(0.75)), alignment: .bottom)
    }
}

// MARK: - StackDemo4

struct StackDemo4: View {
    var body: some View {
        // VStack 默认是内部 View 的大小决定，而并不是全局占满所有宽度和高度的。通过 border 修饰符可以看出。
        VStack(alignment: .leading, spacing: 200) {
            Text("John Joe")
                .font(.headline)
                .border(.red)

            Text("CEO")
                .font(.subheadline)
                .border(.blue)
        }
        .foregroundColor(.white)
        .padding(10)
        .background(.purple)
        // 给 VStack 设定一个 frame，让其宽度大于 VStack 的宽度，高度小于 VStack 的高度，看看效果：
        // VStack 显示的内容会超出 frame 的大小。
        // 默认 center 的情况下，VStack 的中心点和 frame 的中心点重合。
        // 如果将 frame 的 alignment 设置为
        // leading - VStack 的显示在组边，垂直方向上由于没有约束，所以 VStack 的垂直方向中心点在 frame 的垂直方向对称轴上
        // topLeading - frame 中的子 View（即 VStack）的左上角与 frame 左上角重合。
        // bottomLeading - frame 的 左下角与内部 content（VStack） 的左下角重合
        // top - frame 的顶部中心点（topCenter）和内部 content（VStack）的 topCenter 点重合
        // center - frame 默认 alignment，表示 frame 的 center 和内部 content（VStack）的 center 点重合。
        // bottom - frame 的 bottomCenter 点与 VStack 的 bottomCenter 点重合。
        // topTrailing, trailing, bottomTrailing 与 *Leading 相同，不再赘述。
        .frame(width: 300, height: 100, alignment: .trailing)
        .background(.red)
        .padding(20)
        .background(.green)
    }
}

    // MARK: - StackDemo5

    /// 演示：双重设置 frame 怎样影响子 View 在 VStack 中的 Spacing 的
    struct StackDemo5: View {
        var body: some View {
            // 我们在 VStack 中放置了三个 Rectangle，并使用 Group 将这三个 Shape 的 frame 设为相同的宽高。
            // 由于第三个矩形内部重新使用 frame 将其大小扩大了一点，
            // 我们知道，在 View 层级结构中，最近的设置会优先于外层设置，所以最终第三个矩形实际宽高为 210 * 110
            // VStack 的默认 spacing 为 10，它决定了 VStack 中的每个子 View 之间的间距。
            // 但实际的垂直方向的间距为：
            // - 第一个矩形与第二个矩形的垂直间距为：5，这是由于第二个矩形在 frame 的外部绘制了宽度为 5 的描边（内部还有 5）
            // - 第二个矩形与第三个矩形之间无间距（这里就是本 Demo 要重点展示的地方）
            //
            // 建议：在 XCode Canvas 的底部选择 Selectable 模式，然后点击 Editor 中的 Group，你可以同时观察三个矩形的 frame 边框（蓝色轮廓线显示）
            // 结论：VStack 是使用直接的下层 frame 来确定子 View 的 frame 的，并不是一直深入到视图层级结构的底层计算出最终大小后才去做垂直间距的布局的。
            VStack {
                Group {
                    Rectangle()
                    Rectangle().stroke(lineWidth: 10)
                    Rectangle().frame(width: 210, height: 110)
                    // 重点看看这个 Circle 的实际大小以及它的 frame 边界在哪里
                    Circle()
                        .strokeBorder(.blue, lineWidth: 50)
                        .frame(width: 200, height: 200)
                        .padding()
                }
                // 给 Group 中的每个 View 统一设置 frame 大小
                .frame(width: 200, height: 100)
            }
        }
    }

  

// MARK: - Previews

struct StackDemos_Previews: PreviewProvider {
    static var previews: some View {
        StackDemo1().previewDisplayName("demo1")
        StackDemo2().previewDisplayName("demo2")
        StackDemo3().previewDisplayName("demo3")
        StackDemo4().previewDisplayName("demo4")
        StackDemo5().previewDisplayName("demo5")
    }
}
