//
//  StrokeDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/9/20.
//

import SwiftUI

// MARK: - StrokeDemo1

/// 演示：Shape 的描边是如何绘制的，以及绘制以后的视图以及 frame 尺寸。
struct StrokeDemo1: View {
    var body: some View {
        VStack(spacing: 16) {
            // Shape 的 stroke() 用于绘制轮廓线（描边），
            // 它会以视图边缘为中心绘制边框，即一半边框在视图内，一半在视图外。
            // 描边是以轮廓线为中心基准的，指定的描边宽度被均匀地绘制在轮廓线的两侧，即轮廓线的内部和外部各占一半
            // 轮廓线是指 Shape 的 frame 边界
            // 在 Canvas（预览区）的底部选择 Selectable 后，点选 View 就可以看到蓝色线标识的视图 frame 边界。
            //
            // 这里使用 Group 是为了在 Canvas 中可以点击 Group 一次看到所有 Group 内的 View 的蓝色边框。
            // Frame: 200 * 100
            Rectangle().frame(width: 200, height: 100)
            // 在 VStack 中，垂直方向上默认的间距为 10，
            Rectangle().frame(width: 200, height: 100)
            // 设置了宽度为 10 的描边，该描边以 frame 的边界（轮廓线）为基准，均匀地绘制在轮廓线两侧
            // 因此，视觉上该 Rectangle 的宽度为 200 + 5（左侧）+ 5（右侧） = 210
            // 观察垂直方向上与上一个矩形的间距也可以看出，垂直间距变为了 5，
            // 这是因为 Stroke 在 frame 边界的外部绘制了宽度为 5 的描边，同时内部也绘制了宽度为 5 的描边
            Rectangle().stroke(lineWidth: 10).frame(width: 200, height: 100)
            // 该矩形被用来作为尺寸参考
            Rectangle().frame(width: 210, height: 110)
        }
    }
}

// MARK: - StrokeDemo2

/// 演示：Stroke 与填充，以及应用 foreground、background、overlay 时的表现、差异及限制。
struct StrokeDemo2: View {
    var body: some View {
        VStack(spacing: 20) {
            Group {
                // 默认情况下，Shape 使用默认的前景色填充，默认前景或背景色因 light 和 dark 模式而不同，
                // - light: foreground：黑色，background：白色
                // - dark: foreground: 白色，background：黑色
                Rectangle()
                // 使用 foregroundColor 可以更改 Shape 的前景色，填充整个 Shape
                Rectangle().foregroundColor(.green)
                // 但是应用 background 会看不到效果，这是因为背景色被前景色挡住了
                Rectangle().background(.blue)
                // 清掉前景色再设置 background，就可以看到指定的背景颜色了。
                Rectangle().foregroundColor(.clear).background(.blue)
                // 使用 stroke 为 Shape 添加描边时，默认前景色就没了，
                // stroke 如果没有指定样式，则会用默认的 foreground 颜色绘制（见第一个矩形中的说明）
                Rectangle().stroke(lineWidth: 10)
                // 指定 stroke 时，可以设定描边的颜色
                Rectangle().stroke(.green, lineWidth: 10)
                // 我们经常会希望描边的同时设置填充色，我们可能会这样写，但实际上此时设置前景色并不能填充 Shape
                // 求证：我想着可能是因为 Stroke 是绘制在前景层上的，所以不再允许设置前景样式了, 而前景层是覆盖真个 View 的 frame 边界的，所以如果允许设置前景，可能会覆盖 Stroke 绘制在 frame 内部的那部分。
                Rectangle().stroke(.red, lineWidth: 10).foregroundColor(.blue)
                // 而应该使用 background 来设置背景色来达到填充的目的
                Rectangle().stroke(.red, lineWidth: 10).background(.blue)
                // 你可能想，使用 overlay 不也能达到同样的填充效果吗？
                // 实际效果是，Overlay 会覆盖子 View 的整个 frame，因为描边有一半是绘制在 frame 内部的，所以使用 overlay 会覆盖掉内部的描边，
                // 注意观察和上一个矩形的区别。
                Rectangle().stroke(.red, lineWidth: 10).overlay(.blue)
            }
            .frame(width: 120, height: 50)
        }
    }
}

// MARK: - StrokeDemo3

/// stroke(), strokeBorder(), border() 的差异。
///
/// 注意：stroke() 和 strokeBorder() 只能应用于 Shape，
/// 不能应用于 Text，Image 等 View，如果要想在非 Shape 上显示边框，可以使用 overlay
///
/// 请在预览视图中的底部选择 selectable 模式观察本例，会更清晰。
///  https://www.hackingwithswift.com/quick-start/swiftui/how-to-draw-a-border-inside-a-view
struct StrokeDemo3: View {
    var body: some View {
        VStack {
            Group {
                Rectangle()
                // stroke() 修改器会以视图边缘为中心绘制边框，即一半边框在视图内，一半在视图外。
                Rectangle().stroke(lineWidth: 10)
                // strokeBorder() 修改器会将视图嵌入边框宽度的一半，然后应用描边，这意味着整个边框都会绘制在视图内部
                Rectangle().strokeBorder(.red, lineWidth: 10)
                // 除了 stroke() 和 strokeBorder() 修改器以外，
                // 还可以使用 border()，该修改器是定义在 View 上的，所有视图都可以使用它来指定边框。
                // Rectangle 符合 Shape 协议，而 Shape 也是 View，所以该矩形也可以使用 border 修改器来设置边框
                // 它们都是在视图边缘向内绘制，不同的是：
                // border 会保留前景色；而 strokeBorder() 绘制边框时（包括使用 stroke()) 会清楚掉前景色
                Rectangle().border(.red, width: 10)
                // 如果你要改变 border() 返回视图的填充颜色，可以使用 foregroundColor
                Rectangle().border(.red, width: 10)
                    .foregroundColor(.purple)
                // 由于 border() 返回的视图填充了前景色，直接应用 background 设置背景色会不起效果
                // 这是因为你设置的背景色被前景层给挡住了。
                Rectangle().border(.red, width: 10)
                    .background(.green)
                // 解决的办法是：设置背景色的同时清除前景色
                // 实际上，如果你仅仅为了填充，设置 foreground 就能办到了，就没必要一定要将样式填充到背景色, 除非你要前景设置透明度配合背景做一些特殊显示效果。
                Rectangle().border(.red, width: 10)
                    .background(.orange)
                    .foregroundColor(.clear)
                // 你可能在想，使用 overlay 不是也可以设置前景样式吗？
                // 是的，但是如果将 overlay 应用到一个有边框的 View 上要特别注意一点：
                // overlay 指定的 View 会覆盖被修改 View 的边界所在区域，它会覆盖视图边界内部绘制的边框
                // 本例中，绿色背景完全覆盖了边框，这不是我们期待的结果
                Rectangle().border(.red, width: 10)
                    .overlay(.green)

                // 一般很少在 Shape 上使用 overlay 再应用另一个 Shape，
                // 多数情况是在比如 Text，Symbols 图标、Image 等视图上使用 overlay 指定一个 Shape，
                // 来模拟一些类似不同形状按钮的效果
                Text("Submit")
                    .bold()
                    .padding()
                    // overlay 应用到被修饰 View 的 frame 边界
                    .overlay(
                        // 所以这里的圆角矩形的 frame 和应用了 padding 的 Text 是一样大的
                        RoundedRectangle(cornerRadius: 16)
                            // 但是这里应用了 stoke，所以这里是有 2 个点宽度绘制到矩形边界以外的。
                            .stroke(.blue, lineWidth: 4)
                    )
            }
            .frame(width: 200, height: 75)
        }
    }
}

// MARK: - StrokeDemo4 - Path and stroke

struct StrokeDemo4: View {
    var checkedIcon = Path { path in
        path.move(to: CGPoint(x: 30, y: 100))
        path.addLine(to: CGPoint(x: 70, y: 150))
        path.addLine(to: CGPoint(x: 120, y: 20))
    }

    var body: some View {
        VStack {
            // Path 上只能应用 stroke()，没有像 Shape 上的 strokeBorder() 修改器
            checkedIcon.stroke(lineWidth: 20)
            checkedIcon.stroke(style: StrokeStyle(lineWidth: 20))
            // lineCap 默认为 butt：
            checkedIcon.stroke(style: StrokeStyle(lineWidth: 20, lineCap: .round))
            checkedIcon.stroke(style: StrokeStyle(lineWidth: 10, lineCap: .round, lineJoin: .miter, dash: [15, 3]))
        }
        .foregroundColor(.blue)
    }
}

// MARK: - Previews

struct StrokeDemos_Previews: PreviewProvider {
    static var previews: some View {
        StrokeDemo1().previewDisplayName("StrokeDemo1")
        StrokeDemo2().previewDisplayName("StrokeDemo2")
        StrokeDemo3().previewDisplayName("StrokeDemo3")
        StrokeDemo4().previewDisplayName("StrokeDemo4")
    }
}
