//
//  AlignmentDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/29.
//

import SwiftUI

/// 对齐指南示例。
///
/// 🚀 永远记住一件事：容器中的所有视图都有一个对齐指南（Alignment Guide)
///
/// 🔥 这篇文章写的太好了，真的是读完这篇就够了 ：
/// https://swiftui-lab.com/alignment-guides/
/// 得知这么好的文章来自于肘子的这篇文章推荐：https://zhuanlan.zhihu.com/p/537627249?utm_id=0
/// 对齐指南实际上是一个数值，它在视图上设置一个点。当需要对其时，只要将这些点对齐到某条引导线上就表示对齐（这条对齐引导线是我们想象出来的，在 VStack 中，你可以想象这条对齐引导线是垂直的一条线，在 HStack 中时水平的一条想象的线）
///
/// 对齐指南是一种功能强大但通常未被充分利用的布局工具。在很多情况下，它们可以帮助我们避免更复杂的选项，
/// 例如锚点首选项。正如你在本例中看到的，对齐方式的改变也可以自动（轻松）动画化。
///
struct AlignmentDemo1: View {
    var body: some View {
        // 要始终记住：容器内的每个视图都有一个对齐指南。
        // VStack 上的 alignment 是为该容器内的所有子 View 隐式设置它们的对齐指南的。
        // 对于 VStack 而言，因为垂直方向上不存在对齐的概念（顺序从上到下摆放），只有考虑水平方向上如何对齐子 View（也就是说在每个子 View 上选择哪个对齐点（一个数值，如 SwiftUI 预定义的 leading 的数值为 0，trailing 为视图 width，center 为宽度的一半），想象有一条垂直方向上的对齐引导线，对齐的目的就是将每个子 View 上的指定的哪个点都对其到这条引导线上）
        VStack(alignment: .trailing) {
            // 第一个方块没有重新制定对齐指南，则它的默认 trailing 位置就是 frame 的宽度，也就是说该正方形的 .trailing 对齐点就是默认的最右边。
            rect
            rect
                .alignmentGuide(.trailing, computeValue: { d in
                    // 打印出这些预定义的对齐点看看他们都是一些什么值？
                    print("d.width: \(d.width), d.height: \(d.height)")
                    print("d[.leading]", d[.leading])
                    print("d[.center]", d[HorizontalAlignment.center])
                    print("d[.trailing]", d[.trailing])
                    print("d[.top]", d[.top])
                    print("d[.center] (vertical)", d[VerticalAlignment.center])
                    print("d[.bottom]", d[.bottom])
                    print("d[.firstTextBaseline]", d[.firstTextBaseline])
                    print("d[.lastTextBaseline]", d[.lastTextBaseline])
                    print("d[.listRowSeparatorLeading]", d[.listRowSeparatorLeading])
                    print("d[.listRowSeparatorTrailing]", d[.listRowSeparatorTrailing])
                    return d[.leading] + 10 // 重新调整过的 trailing 点位于 leading(默认最左边）的位置 + 10 个点（水平轴向右 10 个点）
                })
            rect
                // 显示定义该 rect 的对齐指南，
                // 在默认的 trialing 位置处右移 10 个点作为新的显式对齐点，
                // 产生的效果就是该 rect 在水平方向上会往左多摆放 10 个点的偏移。
                .alignmentGuide(.trailing, computeValue: { d in
                    // d[.trailing] 是读取隐式 .trailing 值，还有一个下标 d[explicit: .trailing] 用以读取该 View 上显式定义的 trailing 值，当然了 View 上未必显式定义过 trailing，所以 d[explicit: .trailing] 可能返回 nil
                    d[.trailing] + 10
                })
            rect
                .alignmentGuide(.trailing, computeValue: { d in
                    // d[explicit: .trailing] 用于读取该 rect 上显式定义的 trailing 值，
                    // 当然了， View 上未必显式定义过 trailing，所以 d[explicit: .trailing] 可能返回 nil
                    d[explicit: .trailing] ?? d.width
                })
            rect
        }
        .border(.red)
    }

    var rect: some View {
        Rectangle()
            .fill(.green)
            .frame(width: 50, height: 50)
    }
}

// MARK: - AlignmentDemo2

/// 动画展示对其变化，以及 frame 对齐的变化。
///
/// https://swiftui-lab.com/alignment-guides/
/// https://gist.github.com/swiftui-lab/812ec44e53fe3ce335248ef724c33463
struct AlignmentDemo2: View {
    @State private var alignment: HorizontalAlignment = .center
    @State private var frameAlignment: Alignment = .center

    var body: some View {
        VStack {
            Spacer()

            VStack(alignment: alignment) {
                LabelView(title: "Athos", color: .green)
                    .alignmentGuide(.leading, computeValue: { _ in 30 })
                    .alignmentGuide(HorizontalAlignment.center, computeValue: { _ in 30 })
                    .alignmentGuide(.trailing, computeValue: { _ in 90 })

                LabelView(title: "Porthos", color: .red)
                    .alignmentGuide(.leading, computeValue: { _ in 90 })
                    .alignmentGuide(HorizontalAlignment.center, computeValue: { _ in 30 })
                    .alignmentGuide(.trailing, computeValue: { _ in 30 })

                LabelView(title: "Aramis", color: .blue) // use implicit guide
            }
            // 如果不给 VStack 设置 frame 大小，VStack 总是紧容器（就是说它的尺寸由最终内部子 View 呈现的大小来决定），这里必须设置大一点才能观察到 frame 中设定的 alignment 的变化情况，否则容易给我们造成不生效的误解。
            .frame(width: 350, alignment: frameAlignment)
            // 套个有色边框更方便观察效果。
            .border(.red)

            Spacer()
            HStack {
                Button("leading") { withAnimation(.easeInOut(duration: 2)) { self.alignment = .leading }}
                Button("center") { withAnimation(.easeInOut(duration: 2)) { self.alignment = .center }}
                Button("trailing") { withAnimation(.easeInOut(duration: 2)) { self.alignment = .trailing }}
            }
            // 这是我在参考代码中加的，目的是为了验证文章中讲的这个知识点 (Frame Alignment)：
            // https://swiftui-lab.com/alignment-guides/
            HStack {
                Text("设置容器 Alignment")
                Button("leading") { withAnimation(.easeInOut(duration: 2)) { self.frameAlignment = .leading }}
                Button("center") { withAnimation(.easeInOut(duration: 2)) { self.frameAlignment = .center }}
                Button("trailing") { withAnimation(.easeInOut(duration: 2)) { self.frameAlignment = .trailing }}
            }
        }
    }

    struct LabelView: View {
        let title: String
        let color: Color

        var body: some View {
            Text(title)
                .font(.title)
                .padding(10)
                .frame(width: 200, height: 40)
                .background(RoundedRectangle(cornerRadius: 8)
                    .fill(LinearGradient(gradient: Gradient(colors: [color, .black]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 2, y: 1))))
        }
    }
}

/// 超酷的 Alignment 动画工具（代码太多，这里就不引入了，可跳到链接处研究）。
///
/// https://swiftui-lab.com/alignment-guides/
/// https://gist.github.com/swiftui-lab/793ca53ad1f2f0d7eb07aa23b54d9cbf
struct AlignmentDemo3: View {
    var body: some View {
        Text("超酷的 Alignment 动画工具：https://gist.github.com/swiftui-lab/793ca53ad1f2f0d7eb07aa23b54d9cbf")
    }
}

// MARK: - AlignmentDemo4

extension HorizontalAlignment {
    private enum WeirdAlignment: AlignmentID {
        static func defaultValue(in d: ViewDimensions) -> CGFloat {
            // 这里故意使用 height 参数来指定以达到比较有趣的效果，实际大部分场景中，定义 HorizontalAlignment 一般使用 width 属性参与计算。
            return d.height
        }
    }

    // 添加一个静态常量方便调用。
    // 实际上 leading, top, trailing, bottom, center 等都有一个 AlignmentID，这么说，我们可以定义任意多的视图上的点作为对齐时使用。
    static let weirdAlignment = HorizontalAlignment(WeirdAlignment.self)
}

/// https://swiftui-lab.com/alignment-guides/
struct AlignmentDemo4: View {
    var body: some View {
        // 在 VStack 上使用了自定义的 weirdAlignment，这意味着容内的所有子 View 都隐式应用了这个对齐指南。而该自定义对齐指南的水平点的选择又故意设置的比较奇怪（根据 View 的高度来决定的，所以本例可看出子 View 越高，它的偏移就越多）
        VStack(alignment: .weirdAlignment, spacing: 10) {
            Rectangle()
                .fill(Color.primary)
                .frame(width: 1)
                .alignmentGuide(.weirdAlignment, computeValue: { d in d[.leading] })

            ColorLabel(label: "Monday", color: .red, height: 50)
            ColorLabel(label: "Tuesday", color: .orange, height: 70)
            ColorLabel(label: "Wednesday", color: .yellow, height: 90)
            ColorLabel(label: "Thursday", color: .green, height: 40)
            ColorLabel(label: "Friday", color: .blue, height: 70)
            ColorLabel(label: "Saturday", color: .purple, height: 40)
            ColorLabel(label: "Sunday", color: .pink, height: 40)

            Rectangle()
                .fill(Color.primary)
                .frame(width: 1)
                .alignmentGuide(.weirdAlignment, computeValue: { d in d[.leading] })
        }
    }

    struct ColorLabel: View {
        let label: String
        let color: Color
        let height: CGFloat

        var body: some View {
            Text(label).font(.title).foregroundColor(.primary).frame(height: height).padding(.horizontal, 20)
                .background(RoundedRectangle(cornerRadius: 8).fill(color))
        }
    }
}

// MARK: - AlignmentDemo5

/// 网友提问以及 Javier 的回答。
///
/// - Q: 我发现有一点很奇怪，那就是 ZStack 会忽略隐式对齐方式，除非你有一个可调整大小的图像或颜色。如果取消注释 Color(.yellow) 一行，它就会默认为 .center。我试过使用 HStack 和 VStack，只有在添加颜色或可调整大小的图像时才能正常工作。把这个放在这里，是为了避免别人浪费几个小时来尝试让 ZStack 对齐工作。非常奇怪！
/// - A: 你好，Brett，在你的代码中，ZStack 并没有忽略 .topLeading。事实上，它仍然在做它应该做的事情。让我们再探讨一下。彩色视图喜欢尽可能地扩展和占据更多空间，而文本视图则喜欢只使用所需的空间来绘制文本。还要注意的是，ZStack 中的对齐参数决定了 ZStack 内部视图之间的对齐方式，而不是视图与 ZStack 边界的对齐方式。删除 "颜色 "视图后，容器内就只剩一个子视图了，文本也就找不到其他视图可以何其对齐了。在您的示例中，如果存在 "颜色 "视图，ZStack 就会根据内容的需要扩展空间。由于 "文本 "视图与黄色的 "颜色 "大视图对齐，因此一切似乎都能如你所愿。如果删除 "颜色 "视图，ZStack 只会扩展到 "文字 "视图的大小。由于文本视图与 ZStack 的大小相同，因此不会注意到任何对齐方式，因为所有的对齐方式都会产生相同的结果。此外，由于 ZStack 在屏幕上居中，因此看起来文本是居中的，尽管居中的是 ZStack。理解这一点的最佳方法是在代码中添加以下内容。
///     ZStack { … }.frame(width: 300, height: 400, alignment: .topLeading).border(Color.red)

/// 尝试不同的组合，你就会明白。或者，也可以运行文章中的代码，这样就可以使用不同的对齐参数了。
///
/// https://swiftui-lab.com/alignment-guides/
struct AlignmentDemo5: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            // Comment the below line out
            Color(.yellow)

            Text("What is going on?")
        }
        .border(.red)
//        .frame(width: 300, height: 400, alignment: .topLeading).border(Color.red)
    }
}

// MARK: - AlignmentDemo6

/// 在前面的示例中，我们看到了如何创建自定义对齐方式 （weirdAlignment）。
/// 但这有什么意义呢？不使用自定义对齐方式也能达到同样的效果。使用自定义对齐方式的真正好处在于，可以用它来对齐视图层次结构中不同分支上的视图。(gu: 不是兄弟节点之间对齐）
///  这个就更酷了，对齐并非只在兄弟节点间对齐，不是兄弟姐妹节点也可以对齐。
///  这就解释了一个有边框和内边距的按钮中的文本为什么可以和外部的另一个 Text 的 baseline 保持对齐。
///
/// https://swiftui-lab.com/alignment-guides/
extension VerticalAlignment {
    private enum MyAlignment: AlignmentID {
        static func defaultValue(in d: ViewDimensions) -> CGFloat {
            return d[.bottom] // 👈🏻 奇怪的是该变为其他任何值，似乎也不影响最终效果，这是为什么呢？
        }
    }

    static let myAlignment = VerticalAlignment(MyAlignment.self)
}

/// 调整非兄弟姐妹。
///
/// 这个真是一个神奇的例子，真是从来都不曾想到还可以利用自定义的 AlignmentGuide 来实现这样的效果。
///
/// https://swiftui-lab.com/alignment-guides/
struct AlignmentDemo6: View {
    @State private var selectedIdx = 1

    let days = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]

    var body: some View {
        HStack(alignment: .myAlignment) {
            Image(systemName: "arrow.right.circle.fill")
                .alignmentGuide(.myAlignment, computeValue: { d in d[VerticalAlignment.center] })
                .foregroundColor(.green)

            VStack(alignment: .leading) {
                ForEach(days.indices, id: \.self) { idx in
                    Group {
                        if idx == self.selectedIdx {
                            Text(self.days[idx])
                                .transition(AnyTransition.identity) // 评论区有网友提出这里是什么意思？删除了也没看到有什么不同，作者回复太长时间以前写的文章，记不太清楚了。
                                .alignmentGuide(.myAlignment, computeValue: { d in d[VerticalAlignment.center] })
                        } else {
                            Text(self.days[idx])
                                .transition(AnyTransition.identity) // 同上
                                .onTapGesture {
                                    withAnimation {
                                        self.selectedIdx = idx
                                    }
                                }
                        }
                    }
                }
            }
        }
        .padding(20)
        .font(.largeTitle)
    }
}

// MARK: - AlignmentDemo7

extension VerticalAlignment {
    private enum MyAlignment2: AlignmentID {
        static func defaultValue(in d: ViewDimensions) -> CGFloat {
            return d[.bottom]
        }
    }

    static let myAlignment2 = VerticalAlignment(MyAlignment2.self)
}

struct AlignmentDemo7: View {
    var body: some View {
        HStack(alignment: .myAlignment2) {
            Text("Hello")

            VStack {
                Text("World")

                VStack {
                    Text("Foo")

                    VStack {
                        Text("Bar")
                            .alignmentGuide(.myAlignment2, computeValue: { dimension in
                                dimension[.bottom]
                            })
                    }
                    .frame(height: 200)
                    .padding()
                    .border(.purple)
                }
                .padding()
                .border(.green)
            }
            .padding()
            .border(.blue)
        }
        .padding()
        .border(.red)
    }
}

// MARK: - AlignmentDemo8

/// 这个是我自定义的 HorizontalAlignment 的一个例子。
///
/// 因为我们希望为垂直方向排列的容器（比如 VStack) 定义如何在水平方向上对齐它的所有子 View，所以我们应该扩展 HorizontalAlignment。 我们可以这么考虑方向：想象一下，因为垂直方向上是顺序摆放的，所以子视图对其是在水平方向上进行的，所谓水平方向，就是说子 View 需要在水平方向上左右移动以进行对齐。
extension HorizontalAlignment {
    private enum QuaterAlignment: AlignmentID {
        static func defaultValue(in context: ViewDimensions) -> CGFloat {
            // 因为要对 View 定义垂直方向上对齐时选择在哪个点对其，也就是说要在 View 上指定一个水平方向的点应该在哪里？这里我们选取在靠前 1/4 宽度的位置。
            context.width / 4
        }
    }

    // 添加一个静态变量方便调用。
    // 从这里也可以看出：我们经常使用的 .leading，.bottom 等实际上都有一个 AlignmentID 和它们对应的。
    static var quarter: HorizontalAlignment = .init(QuaterAlignment.self)
}

struct AlignmentDemo8: View {
    var body: some View {
        VStack(alignment: .quarter) {
            TheBox().frame(width: 60)
            TheBox().frame(width: 90)
            TheBox().frame(width: 120)
        }
        .border(.green)
    }

    struct TheBox: View {
        var body: some View {
            HStack(spacing: 1) {
                ForEach(0 ..< 4) { _ in Color.blue }
            }
            .frame(height: 30)
        }
    }
}

// MARK: - AlignmentDemo9

/// 这是官方文档提供的一个例子。
///
/// 最早看了还不明白，但是仔细研读 AlignmentDemo1 注释中的那篇文章后，这个例子就太容易理解了。官方的文档写的真难以看懂。
struct AlignmentDemo9: View {
    var body: some View {
        VStack {
            // VStack 中的子 View 在水平方向上默认是居中显示的，可以通过 alignment 参数来设置对齐方式
            VStack {
                Text("Today's Weather")
                    .font(.title)
                    .border(.gray)
                HStack {
                    Text("🌧")
                    Text("Rain & Thunderstorms")
                    Text("⛈")
                }
                .border(.red)
            }
            .border(.gray)

            Divider()
                .padding()

            VStack {
                Text("Today's Weather")
                    .font(.title)
                    .border(.gray)
                HStack {
                    Text("🌧")
                    Text("Rain & Thunderstorms")
                    Text("⛈")
                }
                .alignmentGuide(HorizontalAlignment.center) { _ in 10 }
                .border(.red)
            }
            .border(.gray)
        }
    }
}

// MARK: - Previews

// #Preview { AlignmentDemo1() }
// #Preview { AlignmentDemo2() }
// #Preview { AlignmentDemo3() }
// #Preview { AlignmentDemo4() }
// #Preview { AlignmentDemo5() }
//#Preview { AlignmentDemo6() }
 #Preview { AlignmentDemo7() }
 #Preview { AlignmentDemo8() }
