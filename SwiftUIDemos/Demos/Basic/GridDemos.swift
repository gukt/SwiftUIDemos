//
//  GridDemosContentView.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/9.
//

import SwiftUI

// MARK: - GridDemo1

struct GridDemo1: View {
    var body: some View {
        // 使用 Grid 结合 GridRow 创建两维布局
        // 每个 GridRow 中的第一个 View 将构成 Grid 的第一列，以此类推。
        // 下面示例将构成一个 2 * 2 的 Grid。
        Grid {
            GridRow {
                Text("Hello")
                Image(systemName: "heart")
            }
            // 当 Divider 在 Stack 中时，divider 会在跨轴（Cross Axis）上延伸，垂直方向上不超过安全区域边界，横向跨整个宽度。
            // 当不在 Stack 中使用时，总是显示水平的分隔符。
            Divider()
                // 要求网格布局不要在指定的轴上提供额外的视图尺寸。
                // 如果不加这个 modifier，则 Grid 会提供额外的宽度空间，即 divier 将在水平方向上尽可能延伸占满空间
                .gridCellUnsizedAxes(.horizontal)
            // 如果我们想将只有一列的 View 放入第一列，可以这样
            GridRow {
                Text("Bar")
            }
            // 放入第 2 列
            GridRow {
                // 第一列为空
                // 这里设置 frame 为 0，来表示占位。
                // 还可以使用以下方式来实现占位 View：
                // Color.clear
                //      .gridCellUnsizedAxes(.horizontal)
                //      .gridCellUnsizedAxes(.vertical)
                // 类似于上面对 Divider 应用了 gridCellUnsizedAxes ，让 Grid 不要为该列分配额外的视图尺寸。
                Color.clear.frame(width: 0, height: 0)

                Text("Baz1")
            }
            // 尽管在 Grid 中能插入任意的 View，但如果它们不是被包含在 GridRow 中，是无法为其定位到底在哪一列的，所以它们会默认居中显示。
            Text("Foo")
            GridRow {
                Image(systemName: "hand.wave")
                Text("World")
            }
        }
        .padding()
        .border(.gray)
    }
}

// MARK: - GridDemo2

struct GridDemo2: View {
    var body: some View {
        // 生成的网格具有和最宽的行（本例中绿色行，共 6 列, 第一列为文本）一样多的列，不足的用空的 Cell 填充。
        // 同样地，一行中最高的那个 Cell 决定了整行的高度。
        // 本例中，因为总高度为 300， 三行都没有设置具体的高度，所以它们将分享相同的高度
        // horizontalSpacing：表示水平方向上元素之间的间距（即列间距）
        // verticalSpacing: 表示行间距
        // alignment: 控制每个 Cell 中子元素的对齐方式（请看第 1 行第 3 列中的小圆点具体显示位置）
        Grid(alignment: .bottomTrailing, horizontalSpacing: 10, verticalSpacing: 1) {
            GridRow {
                Text("Row 1")
                ForEach(0..<2) { _ in Color.red }
                // 小圆点位于所在列的右下方，受 Grid 中的 alignment 控制的。
                Circle().fill(.red).frame(width: 20, height: 20)
            }
            GridRow {
                Text("Row 2")
                ForEach(0..<5) { _ in Color.green }
            }
            GridRow {
                Text("Rooooooooooooooooooooow 3") // 超长的文本也不会将行撑高
                ForEach(0..<4) { _ in Color.blue }
            }
        }
        .frame(height: 200)
        .padding()
    }
}

// MARK: - GridDemo3

struct GridDemo3: View {
    var body: some View {
        Grid(horizontalSpacing: 30, verticalSpacing: 30) {
            ForEach(0..<5) { row in
                GridRow {
                    ForEach(0..<5) { column in
                        Text("(\(column), \(row))")
                    }
                }
            }
        }
        .padding()
        // 添加圆角边框
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(.gray))
    }
}

// MARK: - GridDemo4

struct GridDemo4: View {
    let rows = [
        GridItem(.fixed(30)),
        GridItem(.fixed(30)),

        GridItem(.fixed(30)),
        // 请观察第 1 列，第 4 行元素的表现，
        // 因为宽度是由本列最宽的那个 cell 尺寸决定的，这里设置了 fixed(100) 影响的是行高。
        // 所以我故意把文本设置的长一点，方便观察 alignment 参数的效果
        // alignment 是控制本单元格视图在本单元格空间内的对齐，本 Cell 的宽度由列宽度决定，高度为 100，就是下面指定的
        // 在这样的一个大空间里，我们可以将 emoji 放到指定的位置
        // spacing 用来表示底部离下一行的间距
        GridItem(.fixed(100), spacing: 0, alignment: .bottomTrailing),

        GridItem(.fixed(30)),
        GridItem(.fixed(30)),

        GridItem(.fixed(30)),
        GridItem(.fixed(30)),

        GridItem(.fixed(30)),
        GridItem(.fixed(30)),

        GridItem(.fixed(30)),
        GridItem(.fixed(30)),

        GridItem(.fixed(30)),
        GridItem(.fixed(30)),
    ]

    var body: some View {
        ScrollView(.horizontal) {
            // HGrid 可以理解成往水平方向上延伸的 Grid，
            // 因为是 LazyHGrid，所以下面定义的 spacing 表示水平方向列间距
            // 列的宽度由本列上尺寸最大的 cell 决定。
            LazyHGrid(rows: rows, spacing: 50) {
                ForEach(0x1f300 ... 0x1f679, id: \.self) { value in
                    Group {
                        Text(String(format: "######## %x", value))
                        Text(emoji(value))
                            .font(.largeTitle)
                            .border(.red)
                    }
                }
            }
        }
    }

    private func emoji(_ value: Int) -> String {
        guard let scalar = UnicodeScalar(value) else { return "?" }
        return String(Character(scalar))
    }
}

// MARK: - GridDemo5

/// GridItem 用于设置 LazyHGrid 或 LazyVGrid 中的单元格的规则。
/// LazyHGrid 用于在水平方向上排列视图，LazyVGrid 用于在垂直方向上排列视图。
///
/// 所谓在水平方向上排列视图的具体解释：
/// 1. 如果我们使用 LazyHGrid，表示我们当有大量视图需要展示是，我们希望它们在水平方向上延升。
/// 2. 使用 LazyHGrid，我们需要定义 rows 参数，表示该 Grid you 多少行（假设有 4 行）
/// 3. 如果我们有 100 个元素，那么这些元素将被分配到 4 行中，每行 25 个元素，排列方式为：先排列第一列中的 4 行，排满之后再排第二列，以此类推。
///
/// Grid 定义的规则包括：大小、对齐方式和间距。
/// - 其中大小的概念是根据它是用在 LazyHGrid 还是 LazyVGrid 来决定的，在 LazyHGrid 中 GridItem 的 size 参数表示行高，在 LazyVGrid 中表示列宽。
/// - spacing 表示间距，如果是 LazyHGrid，表示行之间的间距，如果是 LazyVGrid，表示列之间的间距。
///
/// 举个实际的例子：
/// 如果我们使用 LazyHGrid 来实现一个水平方向上扩展的 Grid，spacing 用来定义行之间的间距，size 用来定义
///
/// 参考：
/// - https://developer.apple.com/documentation/swiftui/lazyhgrid
/// - https://www.w3xue.com/exp/article/20216/74144.html
struct GridDemo5: View {
    let rows = [
        GridItem(.fixed(30), spacing: 1),
        // 默认 alignment 为 center
        GridItem(.fixed(120), spacing: 10, alignment: .bottomTrailing),
        GridItem(.fixed(90), spacing: 20),
        GridItem(.fixed(10), spacing: 50),
    ]

    var body: some View {
        ScrollView(.horizontal) {
            LazyHGrid(rows: rows, spacing: 5) {
                ForEach(0 ... 300, id: \.self) { _ in
                    Color.red.frame(width: 30)
                    // 如果不指定高度，则高度和父容器一致，
                    // 看看该 cell 的对齐方式。因为本 cell 行高 120，列宽 120（由下一个 cell 撑大的）
                    Color.green.frame(width: 60, height: 60)
                    // Grid 的列宽是由每列中最宽的 Cell 决定的。
                    // 此 Cell 的宽度设置为本列最宽，用于查看列宽效果，同时也为了测试上一行中的 alignment
                    Color.blue.frame(width: 120)
                    Color.yellow.frame(width: 30)
                }
            }
            .border(.blue)
        }
        .border(.purple)
        .padding()
    }
}

// MARK: - GridDemo6

/// https://designcode.io/swiftui-handbook-lazy-grid
struct GridDemo6: View {
    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 80))]) {
            ForEach(0..<20) { _ in
                Rectangle()
                    // 如果这里没有指定每个 item 的高度，则 Grid 好像默认给每个 item 的高度为 10
                    // 如果我们想让高度和宽度保持一致比较困难，这里指定 100 看起来好像是正方形，实际上并宽度是 92.5，可以通过在 Rectangle 外部套一个 GeometryReader 来获取。
                    .frame(height: 100)
                    ._printSelf()
            }
        }
    }
}

// MARK: - GridDemo6_1

struct GridDemo6_1: View {
    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 80))]) {
            ForEach(0..<20) { _ in
                Rectangle()
                    // 套用一个 scaledToFill 或 scaledToFit 可以让其自动显示为正方形
                    // TODO: 继续研究看看为什么这样可以生效？
                    .scaledToFill()
            }
        }
    }
}

// MARK: - GridDemo6_2

struct GridDemo6_2: View {
    var body: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 80))]) {
                ForEach(0..<20) { index in
                    VStack {
                        Thumbnail()
                        // 套用一个 scaledToFill 或 scaledToFit 可以让其自动显示为正方形
                        // TODO: 继续研究看看为什么这样可以生效？
//                            ._printSize()

                        Text("loooooooooooooooooooooooong text: \(index)")
                    }
                    .padding(8)
                    .border(.blue)
                }
            }
        }
    }

    struct Thumbnail: View {
        var body: some View {
            Image(systemName: "heart")
                .resizable()
                .aspectRatio(contentMode: .fit)
//                .padding()
//                .border(.green)
        }
    }
}

/// https://www.appcoda.com/learnswiftui/swiftui-gridlayout.html
struct GridDemo7: View {
    private var symbols = ["keyboard", "hifispeaker.fill", "printer.fill", "tv.fill", "desktopcomputer", "headphones", "tv.music.note", "mic", "plus.bubble", "video"]

    private var colors: [Color] = [.yellow, .purple, .green]

    private var gridItemLayout = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        ScrollView {
            // 三列平分横向空间。
            // alignment 默认为 center，调整为 leading 和 trailing 看看效果
            // spacing 控制主轴方向上的间隙，
            // 对于 LazyVGrid 就是行距，对于 LazyHGrid 就是列间距。
            LazyVGrid(columns: gridItemLayout, alignment: .center, spacing: 100) {
                ForEach(0 ... 9999, id: \.self) { index in
                    Image(systemName: symbols[index % symbols.count])
                        .font(.system(size: 30))
                        .frame(width: 50, height: 50)
                        .background(colors[index % colors.count])
                        .cornerRadius(10)
                        .padding()
                        .border(.gray)
                }
            }
        }
    }
}

/// https://www.appcoda.com/learnswiftui/swiftui-gridlayout.html
struct GridDemo7_1: View {
    private var symbols = ["keyboard", "hifispeaker.fill", "printer.fill", "tv.fill", "desktopcomputer", "headphones", "tv.music.note", "mic", "plus.bubble", "video"]

    private var colors: [Color] = [.yellow, .purple, .green]

    // 这里改成使用 Array(repeating:)
    // 这里的 spacing 控制列间距（对于应用到 LazyVGrid 来说）
    // GridItem 中定义的 spacing 具体代表什么取决于它是应用到 LazyVGrid 还是 LazyHGrid，如果是 LazyVGrid 就表示列间距，如果被应用到 LazyHGrid 就表示行间距。
    // 这里指定列间距为 0
    private var gridItemLayout = Array(repeating: GridItem(.flexible(), spacing: 0), count: 3)

    var body: some View {
        ScrollView {
            LazyVGrid(columns: gridItemLayout, alignment: .center) {
                ForEach(0 ... 9999, id: \.self) { index in
                    Image(systemName: symbols[index % symbols.count])
                        .font(.system(size: 30))
                        .background(colors[index % colors.count])
                        .cornerRadius(10)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding()
                        .border(.red)
                        // 紧接着在内部就通过 aspectRatio 调整其被修饰子元素的宽高比为 1，也就是正方形。
                        .aspectRatio(1, contentMode: .fit)
                        // 父级指定 frame 的宽度占最大空间，由于 Grid 列设置为了 flexible，这样设置就会让其占满横向所有空间。
                        .frame(maxWidth: .infinity)
                        .padding()
                        .border(.green)
                }
            }
        }
    }
}

struct GridDemo7_2: View {
    private var symbols = ["keyboard", "hifispeaker.fill", "printer.fill", "tv.fill", "desktopcomputer", "headphones", "tv.music.note", "mic", "plus.bubble", "video"]

    private var colors: [Color] = [.yellow, .purple, .green]

    // .flexible 只是控制网格布局的尺寸类型之一。
    // 如果你想在一行中放置尽可能多的项目，你可以使用 adaptive 以自适应大小。
    // 这里指定最小列宽为 50，
    private var gridItemLayout = [GridItem(.adaptive(minimum: 50))]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: gridItemLayout, alignment: .center) {
                ForEach(0 ... 9999, id: \.self) { index in
                    Image(systemName: symbols[index % symbols.count])
                        .font(.system(size: 30))
                        .frame(minWidth: 0, maxWidth: .infinity, minHeight: 50)
                        .background(colors[index % colors.count])
                        .cornerRadius(10)
                }
            }
        }
    }
}

// MARK: - Previews

#Preview { GridDemo1() }
// #Preview { GridDemo6() }
// #Preview { GridDemo6_1() }
// #Preview { GridDemo6_2() }
#Preview { GridDemo7() }
#Preview { GridDemo7_1() }
#Preview { GridDemo7_2() }
