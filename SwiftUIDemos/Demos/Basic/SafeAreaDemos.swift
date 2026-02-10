//
//  SafeAreaDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/12/7.
//

import SwiftUI

/// 安全区域定义了视图中未被导航栏、标签栏、工具栏或其他视图覆盖的区域。SwiftUI 视图尊重开箱即用的安全区域。但在很多情况下，您需要自定义这一行为。
///
/// Majid 的文章中给出一张图挺好的解释了安全区域的示意图：https://swiftwithmajid.com/public/safearea10.png
///
/// 默认情况下，SwiftUI 只在安全区域内放置视图。
///
/// https://swiftwithmajid.com/2021/11/03/managing-safe-area-in-swiftui/
struct SafeAreaDemo1: View {
    var body: some View {
        // 要显示标题，必须要有 NavigationView
        NavigationView {
            ZStack {
                LinearGradient(
                    colors: [.red, .yellow],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                // ignoresSafeArea 视图修改器,通过忽略安全区域来扩展视图和填充空间。
                // ignoresSafeArea有两个参数，允许我们设置忽略安全区域的方向和区域。
                // 在默认情况下，不指定参数的 .ignoresSafeArea() 代表着在全部方向，忽略全部的安全区域划分（SafeAreaRegions）。
                // 通过指定 edges 参数，我们可以让某个或某几个边突破安全区域的限制。
//                .ignoresSafeArea()
                .navigationTitle("Hello World")
            }
        }
    }
}

/// 让我们深入了解一下 ignoresSafeArea 视图修改器的可能参数。
///
///     - region:
///         安全区域类型。例如，它可以是父容器 (parent container)、键盘 (keyboard) 或 all。
///     - edges:
///         边缘参数允许我们忽略以下方向或一组方向的安全区域，它是 OptionSet 类型。
///         可以是 top, leading, bottom, trailing, horizontal, vertical, all, 或者他们的任意组合。
///
///         https://fatbobman.com/posts/safeArea/
///
///         通过指定 edges，我们可以让某个或某几个边突破安全区域的限制。
///         // 只扩展到底部
//    .ignoresSafeArea(edges: .bottom)
//
//    // 扩展到顶部和底部
//    .ignoresSafeArea(edges: [.bottom, .trailing])
//
//    // 横向扩展
//    .ignoresSafeArea(edges:.horizontal)
///
struct SafeAreaDemo1_1: View {
    @State private var name = ""
    @FocusState private var focused: FocusedField?

    private enum FocusedField: Hashable {
        case name, password
    }

    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    colors: [.red, .yellow],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                // 通过指定 edges 参数，我们可以让某个或某几个边突破安全区域的限制。
                // ignoresSafeArea 相较于 SwiftUI 1.0 提供的 edgesIgnoringSafeArea（已废弃） 最大的提升便是允许我们设置 SafeAreaRegions 。
                // SafeAreaRegions 定义了三种安全区域划分：
//                container
//                由设备和用户界面内的容器所定义的安全区域，包括诸如顶部和底部栏等元素。
//                keyboard
//                与显示在视图内容上的任何软键盘的当前范围相匹配的安全区域。
//                all（默认）
//                上述两种安全区域划分的合集
                // 从 iOS 14 开始，SwiftUI 计算视图的安全区域时，将软键盘在屏幕上的覆盖区域（iPadOS 下，将软键盘缩小后键盘的覆盖区域将被忽略）也一并进行考虑。因此，无需使用任何额外的代码，视图便自动获得了键盘避让的能力。但有时，并非所有的视图都需要将软键盘的覆盖区域从安全区域中去除，因此需要正确地设置 SafeAreaRegions 。
                .ignoresSafeArea(.keyboard, edges: .bottom)
                .ignoresSafeArea(.container, edges: [.top, .horizontal])

                // NOTE：这个文本框获得焦点是我加的，不是 Majid 原来文章里有的，它只是写了上面的两行 ignoresSafeArea 并指定了 region 参数，我是不太明白这个参数到底是做什么用的？
                TextField("Name", text: $name)
                    .focused($focused, equals: .name)
            }
            .navigationTitle("Hello World")
        }
    }
}

struct SafeAreaDemo1_2: View {
    var body: some View {
        NavigationView {
            LinearGradient(
                colors: [.red, .yellow],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            .navigationTitle("Hello World")
            .safeAreaInset(edge: .bottom, alignment: .center, spacing: 0) {
                Color.clear
                    .frame(height: 20)
                    .background(Material.bar)
            }
        }
    }
}

/// 将视图显示超出安全区域。这一般用在需要将背景填满整个屏幕的场合。
struct SafeAreaDemo2: View {
    var body: some View {
        // 默认情况下，这个颜色会填充在屏幕安全区域以内。（去掉下面的 ignoresSafeArea 试试）
        // 垂直方向上的安全区域是指顶部的摄像头区域，和底部的 Home Indicator。
        Color.red
            // Expands the view out of its safe area.
            // 将 View 扩展到安全区域之外。
            .ignoresSafeArea()
    }
}

/// 第二个参数 edges 用以指定视图的哪些边缘可以超出安全区域。
/// edges 的类型是 Edge.Set, 他是一个 OptionSet 类型，可以指定：.top, .bottom, .leading, .trailing, .vertical, .horiziontal. 以及 .all
struct SafeAreaDemo2_1: View {
    var body: some View {
        Color.red
            .ignoresSafeArea(edges: .top)
    }
}

struct SafeAreaDemo2_2: View {
    var body: some View {
        Color.red
            .ignoresSafeArea(edges: .bottom)
    }
}

struct SafeAreaDemo2_3: View {
    var body: some View {
        Color.red
            // 你也许觉得设置 vertical 和设置 all 效果是一样的，但是实际上不是的。你可曾考虑到屏幕横向时的情况？
            // 请在 Previewer 中选择 Orientation Variants 试试横向时的效果。
            .ignoresSafeArea(edges: .vertical)
    }
}

struct SafeAreaDemo2_4: View {
    var body: some View {
        Color.red
            .ignoresSafeArea(edges: .horizontal)
    }
}

/// ignoresSafeArea 的第一个参数 safeAreaRegions
struct SafeAreaDemo3: View {
    var body: some View {
        Color.red
            .ignoresSafeArea(.all)
    }
}

struct SafeAreaDemoxxx: View {
    var body: some View {
        Color.red
            .edgesIgnoringSafeArea(.all)
    }
}

// MARK: safeAreaInsetDemo1

/// 如何用自定义内容嵌入安全区域
/// Updated for Xcode 15，New in iOS 15
///
/// SwiftUI 提供了 safeAreaInset() 修改器，可让我们将内容放置在设备的安全区域之外，同时还能让其他视图调整布局，使其内容保持可见，这实际上是缩小了安全区域（gu:换句话说，就是说，我要在底部安全区域的上面还要再加点内容，你布局时要考虑这部分空间已经被我占用了，把我视为底部安全区域占用空间扩大了，所以你的安全区域就缩小了），以确保所有内容都能按预期显示。这不同于 ignoresSafeArea()，后者只是扩展视图的边缘，使其从边缘到边缘。
/// 例如，一个列表通常会滚动到屏幕的最末端，但我们可以在底部的安全区域外放置一些东西，然后让列表自动调整其嵌入，这样当我们滚动到最末端时，就可以看到所有内容了：
///
/// 重要信息：在 iOS 15.2 之前，该功能只适用于 ScrollView，但从 15.2 及以后版本开始，该功能也适用于 List 和 Form。
///
/// https://www.hackingwithswift.com/quick-start/swiftui/how-to-inset-the-safe-area-with-custom-content
struct safeAreaInsetDemo1: View {
    var body: some View {
        NavigationStack {
            // 默认情况下，列表的最底部是不会超出安全区域的。也就是说安全区域会保留出来。
            // 此时，我们如果需要
            List(0 ..< 20) { i in
                Text("Row \(i)")
            }
            .navigationTitle("Select a row")
            // 使用 safeAreaInset，我们可以在底部安全区域外（也就是底部安全区域的上面）放置一些东西，此时列表会自动调整起其嵌入（列表的最底部也会被挤到我们放置内容的上面）
            // NOTE: 个人感觉这个可以替代以前需要在底部安全区域显示内容时使用 toolbarItem 并设置 placement 为 .bottom 的方式在底部显示一些内容。另外，有一些底部 segmented 风格的到导航栏好像也可以使用这种方式实现。
            // 如果您需要在内容和安全区域嵌入内容之间留出额外空间，请添加一个间距参数，如下所示：.safeAreaInset(edge: .bottom, spacing: 50)。
            .safeAreaInset(edge: .bottom, spacing: 50) {
                Text("Outside Safe Area")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    // 加一个红色边框，为的是让我们看到我们在底部安全区域外插入的内容 frame 边界在哪里？
                    .border(.red)
                    // 填充的背景默认会超出安全区域的。所以底部包括安全区域全填充了背景色。
                    .background(.indigo)
            }
        }
    }
}

// MARK: safeAreaInsetDemo1_1

/// 底部放置一个 segmented picker。（这是对作者示例的扩展个人理解和实践）
/// 以前用 overlay(alignment: .bottom) 或者 toolbarItem(placement: .bottom) 也可以实现，现在多了一种方式。
/// 不同方式有不同的特点和优缺点：
///
/// - 使用 overlay，原先页面中布局的内容不会自动调整其底部安全区域嵌入，本例中 list 底部和 picker 内容会叠到一起，实际上我们是希望他们之间自动留有默认间隙的。
/// - 如果使用 toolbar { ToolBarItem(placement: .bottomBar) ... } 这种方式底部 toolbar 会默认带有背景样式，如果这正是你想要的，你可以使用 toolbar 的方式在底部放置内容。如果不是，请考虑使用 safeAreaInset modifier。
/// - safeAreaInset 会让内容自动调整其嵌入。而且不带有 toolbar 默认样式，如果我们需要底部插入的内容可以自由化定制样式，底部插入内容使用 safeAreaInset 就比较合适。
struct safeAreaInsetDemo1_1: View {
    @State private var type: String?
    var types: [String] = ["By Plant", "By Care", "By Date"]

    var picker: some View {
        Picker("", selection: $type) {
            ForEach(types, id: \.self) {
                Text($0)
            }
        }
        .pickerStyle(.segmented)
        .fixedSize()
    }

    var body: some View {
        NavigationStack {
            List(0 ..< 20) { i in
                Text("Row \(i)")
            }
            .navigationTitle("Select a row")
            // 使用 overlay 的缺点是：list 的底部不会自动调整其嵌入。打开下面代码试试。
            //            .overlay(alignment: .bottom) {
            //                picker
            //            }
            // 使用 toolbar 的方式，可以解决使用 overlay 时 list 底部不自动调整嵌入的缺点，但是 toolbar 会有默认的 toolbar 样式（浅灰色背景和分割线），如果这时我们想要的那使用 toolbar 在底部安全区域外加入内容是比较合适的，如果不是可考虑使用 safeAreaInset。
            // 打开下面的代码试试。
            //            .toolbar {
            //                ToolbarItem(placement: .bottomBar) {
            //                    picker
            //                }
            //            }
            // 使用 safeAreaInset 指定底部安全区域外的嵌入内容的好处时，它可以让其他内容自动调整其底部嵌入（缩小了他们的安全区域）。
            .safeAreaInset(edge: .bottom) {
                picker
            }
        }
    }
}

// MARK: safeAreaInsetDemo1_2

/// 您还可以为安全区域嵌入内容添加对齐方式，
///
/// .safeAreaInset(edge: .bottom, alignment: .trailing) {
///
/// 通过 alignment 设置内容的对齐方式
///
/// 这对于不占用全部可用空间的情况非常有用。例如，我们可以将一个信息按钮放在底部的尾角，就像这样：

/// 提示：如果需要，您可以多次应用 safeAreaInset()，每次嵌入都会考虑到之前的嵌入。
/// https://www.hackingwithswift.com/quick-start/swiftui/how-to-inset-the-safe-area-with-custom-content
struct safeAreaInsetDemo1_2: View {
    var body: some View {
        NavigationStack {
            List(0 ..< 20) { i in
                Text("Row \(i)")
            }
            .navigationTitle("Select a row")
            .safeAreaInset(edge: .bottom, alignment: .trailing) {
                Button {
                    print("Show help")
                } label: {
                    Image(systemName: "info.circle.fill")
                        .font(.largeTitle)
                        .symbolRenderingMode(.multicolor)
                        .padding(.trailing)
                }
                .accessibilityLabel("Show help")
            }
        }
    }
}

// MARK: - SafeAreaInsetsDemo2

struct SafeAreaInsetsPreferenceKey: PreferenceKey {
    static var defaultValue = EdgeInsets()
    static func reduce(value: inout EdgeInsets, nextValue: () -> EdgeInsets) {
        value = nextValue()
    }
}

extension View {
    /// 读取被修饰视图的 SafeAreaInsets（安全区域插值），当被修饰试图的 SafeAreaInsets 发生变化时，将其写入 `safeInsets` 绑定。
    func readSafeAreaInsets(_ safeInsets: Binding<EdgeInsets>) -> some View {
        background(
            GeometryReader { geo in
                Color.clear.preference(
                    key: SafeAreaInsetsPreferenceKey.self,
                    value: geo.safeAreaInsets
                )
            }
            .onPreferenceChange(SafeAreaInsetsPreferenceKey.self) { value in
                safeInsets.wrappedValue = value
            }
        )
    }

    /// 读取被修饰视图的 SafeAreaInsets（安全区域插值），当被修饰试图的 SafeAreaInsets 发生变化时，执行指定的 `action` 闭包。
    func readSafeAreaInsets(perform action: @escaping (EdgeInsets) -> Void) -> some View {
        background(
            GeometryReader { geo in
                Color.clear.preference(
                    key: SafeAreaInsetsPreferenceKey.self,
                    value: geo.safeAreaInsets
                )
            }
            .onPreferenceChange(SafeAreaInsetsPreferenceKey.self, perform: action)
        )
    }

    func printSafeAreaInsets(_ identifier: Any? = nil) -> some View {
        background(
            GeometryReader { geo in
                Color.clear.preference(
                    key: SafeAreaInsetsPreferenceKey.self,
                    value: geo.safeAreaInsets
                )
            }
            .onPreferenceChange(SafeAreaInsetsPreferenceKey.self) { insets in
                if let identifier {
                    print("SafeAreaInsets: identifier: \(identifier), \(insets)")
                } else {
                    print("SafeAreaInsets: \(insets)")
                }
            }
        )
    }
}

/// 如何获取 SafeAreaInsets
///
/// 上面是在视图上扩展了几个方法，用于方便获取到指定视图的 safeAreaInsets 、同时也提供了打印、或执行回调的便利方法。
///
/// 什么是 SafeAreaInsets
/// SafeAreaInsets 是用来确定视图安全区域的插入值。对于根视图来说，safeAreaInsets 反映的是状态栏、导航栏、主页提示器以及 TabBar 等在各个边的占用数值。
/// 对于视图层次上的其他视图，safeAreaInesets 只反映视图中被覆盖的部分。如果一个视图可以完整地放置在父视图的安全区域中，该视图的 safeAreaInsets 为 0。当视图尚未在屏幕上可见时，该视图的 safeAreaInset 也为 0 。
///
/// 在 SwiftUI 中，开发者通常只有在需要获取 StatusBar + NavBar 的高度或 HomeIndeicator + TabBar 的高度时才会使用到 safeAreaInsets 。
///
/// https://fatbobman.com/posts/safeArea/
struct SafeAreaInsetsDemo2: View {
    @State private var safeAreaInsets = EdgeInsets()

    var body: some View {
        Text("Hello World")
            // 直接读取到一个绑定变量。
            // 对于当前被修饰的 Text 视图来说，safeAreaInesets 只反映视图中被覆盖的部分。如果一个视图可以完整地放置在父视图的安全区域中，该视图的 safeAreaInsets 为 0。
            // 因此这里我们得到： insets: EdgeInsets(top: 0.0, leading: 0.0, bottom: 0.0, trailing: 0.0)
            // 表示都为 0，如果想要看到有值的，请看下一个例子，我们使用 VStack，或者 Color 这类视图会默认占满整个屏幕，但是我们知道，整个屏幕还包括：顶部的系统状态栏（就是最顶部的那个带挖孔的摄像头区域），也包含 toolbar 和底部的  Home Indicator 区域（一条小横杆的那种）
            .readSafeAreaInsets($safeAreaInsets)
            // 也可以执行指定的回调。
            .readSafeAreaInsets { insets in
                print("insets: \(insets)")
            }
            // 或者如果我们只想将 safeAreaInsets 打印出来看看
            .printSafeAreaInsets()
    }
}

struct SafeAreaInsetsDemo2_1: View {
    var body: some View {
        Color.clear
            // Output: SafeAreaInsets: EdgeInsets(top: 59.0, leading: 0.0, bottom: 34.0, trailing: 0.0)
            .printSafeAreaInsets()
    }
}

struct SafeAreaInsetsDemo2_2: View {
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            Color.clear
                // 不加 searchable 输出：
                //      SafeAreaInsets: EdgeInsets(top: 59.0, leading: 0.0, bottom: 34.0, trailing: 0.0)
                // 加了 searchable 后输出：
                //      SafeAreaInsets: EdgeInsets(top: 149.66666666666669, leading: 0.0, bottom: 33.999999999999886, trailing: 0.0)
                // 让搜索框获得焦点后自动弹到顶部后的输出：
                //      SafeAreaInsets: EdgeInsets(top: 105.66666666666669, leading: 0.0, bottom: 33.999999999999886, trailing: 0.0)
                .searchable(text: $searchText)

                // 注意：对于每个视图来说都有 SafeAreaInsets 的概念，如果将该语句放到外面去修饰 NavigationStack 视图，那么，不管有没有 searchabar 也不管它有没有获得焦点，对于 NavigationStack 来说，都是返回：SafeAreaInsets: EdgeInsets(top: 59.0, leading: 0.0, bottom: 34.0, trailing: 0.0)

                // 实际上这里会输出两次：
                //      SafeAreaInsets: EdgeInsets(top: 0.0, leading: 0.0, bottom: 0.0, trailing: 0.0)
                //      SafeAreaInsets: EdgeInsets(top: 149.66666666666669, leading: 0.0, bottom: 33.999999999999886, trailing: 0.0)
                .printSafeAreaInsets()
                // 如果我们加上 navigationTitle，会发现还有进一步压缩视图的安全区域大小（即 SafeAreaInsets 的 top 又增大了）。
                .navigationTitle("SafeAreaInsetsDemo2_2")
        }
//        .printSafeAreaInsets()
    }
}

 #Preview { SafeAreaDemo1() }
// #Preview { SafeAreaDemo1_1() }
//
// #Preview { SafeAreaDemo1_2() }
// #Preview { SafeAreaDemo2_1() }
// #Preview { SafeAreaDemo2_2() }
// #Preview { SafeAreaDemo2_3() }

// #Preview { safeAreaInsetDemo1() }
// #Preview { safeAreaInsetDemo1_1() }
// #Preview { safeAreaInsetDemo1_2() }
// #Preview { SafeAreaInsetsDemo2() }
// #Preview { SafeAreaInsetsDemo2_1() }
#Preview { SafeAreaInsetsDemo2_2() }
