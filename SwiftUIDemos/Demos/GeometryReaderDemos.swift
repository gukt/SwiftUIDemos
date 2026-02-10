//
//  GeometryReaderDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/29.
//

import SwiftUI

// MARK: - Helers

extension View {
    func _print(_ value: Any...) -> Self {
        print("✨", value)
        return self
    }

    func _warn(_ value: Any...) -> Self {
        print("⚠️", value)
        return self
    }

    func _printSelf() -> Self {
        _print(type(of: self), self)
    }

    func _printSize() -> some View {
        GeometryReader { geo in
            _print(type(of: self), "Size:", geo.size)
        }
    }
}

// MARK: - GeometryReaderDemo1

/// SwiftUI 布局核心原理
///
/// 分 3 步：
/// - 父 View 给出建议的尺寸。
/// - 子 View 根据自身特性给出自己的尺寸。
/// - 父 View 根据子 View 的尺寸对子 View 进行布局。
///
/// GeometryReader 的主要作用就是：能够获取到父 view 建议的尺寸。
/// https://www.jianshu.com/p/eefca96c0737
/// https://www.swiftanytime.com/blog/geometry-reader-in-swiftui
/// https://www.hackingwithswift.com/books/ios-swiftui/understanding-frames-and-coordinates-inside-geometryreader
struct GeometryReaderDemo1: View {
    var body: some View {
        // HStack 作为父 View 由 frame 设定了宽度和高度，这就是父 View 给出的尺寸。
        // Text 根据内容来决定自身宽度。
        // 剩余的宽度留给了 Rectangle 矩形。
        // GeometryReader 的主要作用就是：能够获取到父view建议的尺寸。
        HStack(spacing: 0) {
            Text("Hello")
            Rectangle()
                .foregroundStyle(.green)
        }
        .frame(width: 200, height: 100)
        .border(.gray)
    }
}

// MARK: - GeometryReaderDemo1_1

/// GeometryReader 有一个有趣的副作用，一开始可能会让你大吃一惊：返回的视图具有灵活的首选大小，这意味着它会根据需要扩展以占用更多空间。如果将 GeometryReader 放入一个 VStack 中，然后在其下方添加一些文本，就可以看到这种效果，就像下面这样：
/// 由于 VStack 占据屏幕所有空间，GeometryReader 占据了 VStack 中的尽可能多的空间。所以它把 More text 顶到最下面了。
/// Note: This is a preferred size, not an absolute size, which means it’s still flexible depending on its parent. 注意：这是首选尺寸，不是绝对尺寸，意味着依赖于 GeometryReader 父容器中的其他内容。
/// 参考： https://www.hackingwithswift.com/books/ios-swiftui/understanding-frames-and-coordinates-inside-geometryreader
struct GeometryReaderDemo1_1: View {
    var body: some View {
        VStack {
            GeometryReader { geo in
                Text("Hello, World!") // GeometryReader 中的文本 Hello, World! 默认显示在左上角。
                    .frame(width: geo.size.width * 0.9, height: 40)
                    .background(.red) // background 会应用到 safeArea 之外。
            }
            // border 不会加到 safeArea 之外。
            .border(.purple)

            Text("More text")
                .background(.blue)
        }
    }
}

// MARK: - GeometryReaderDemo1_2

/// 利用 GeometryReader 实现左边两个视图，左边占 1/3，右边 2/3。
/// https://www.hackingwithswift.com/quick-start/swiftui/how-to-provide-relative-sizes-using-geometryreader
struct GeometryReaderDemo1_2: View {
    var body: some View {
        GeometryReader { geometry in
            HStack(spacing: 0) {
                Text("Left")
                    .font(.largeTitle)
                    .foregroundStyle(.black)
                    .frame(width: geometry.size.width * 0.33)
                    .background(.yellow)
                Text("Right")
                    .font(.largeTitle)
                    .foregroundStyle(.black)
                    .frame(width: geometry.size.width * 0.67)
                    .background(.orange)
            }
        }
        .frame(height: 50)
    }
}

// MARK: - GeometryReaderDemo2

struct GeometryReaderDemo2: View {
    var body: some View {
        HStack(spacing: 0) {
            // GeometryReader 的主要作用就是：能够获取到父 view 建议的尺寸。
            // 输出：proxy.size: (100.0, 100.0)
            // 看起来 HStack 为第一个子视图分配的建议尺寸为 100 * 100，而 GeometryReader 也是一个 View，它作为 HStack 的子视图，由于它没有给出自己的具体尺寸限定，所以就使用了父 View 建议 的尺寸（100），所以，绿色矩形的宽度变为了 100
            // 我们可以在 GeometryReader 上使用 frame(width:height:) 来指定自身尺寸看看
            GeometryReader { geometry in
                let _ = print("proxy.size: \(geometry.size)")
                Text("Hello")
                    .border(.red)
            }
//            .frame(width: 150)

            Rectangle()
                .foregroundStyle(.green)
        }
        .frame(width: 200, height: 100)
        .border(.gray)
    }
}

// MARK: - GeometryReaderDemo3

/// 对上例的一个细微修改。
struct GeometryReaderDemo3: View {
    var body: some View {
        GeometryReader { geometry in
            Color.green
                // 这里在 View 上扩展了 _print 方法，可以很方便地进行打印输出测试。
                ._print(geometry)
                // 由于 GeometryReader 是整个页面的根节点，所以它占满屏幕
                // 输出：["proxy.size: (393.0, 759.0)"]
                // 它的输出表示父 View 给出的建议尺寸为 393 * 759，我用的是 iPhone 15 Pro 模拟器，按照 Apple 设计指南中的规格表可以看出 iPhone 15 Pro 的尺寸为 393x852 点（1179x2556 像素@3x）,高度差了 93 点，这是因为 iPhone 15 Pro 的底部有一个 Home Indicator，顶部有个刘海，两者相加占 93 点（从下面的 safeAreaInsets 输出可以看的出）
                // https://developer.apple.com/design/human-interface-guidelines/layout#Device-screen-sizes-and-orientations
                ._print("proxy.size: \(geometry.size)")
                // ["proxy.safeAreaInsets", SwiftUI.EdgeInsets(top: 59.0, leading: 0.0, bottom: 34.0, trailing: 0.0)]
                // 这里正好解释了上面输出 proxy.size 在高度上少掉的 93 点
                ._print("proxy.safeAreaInsets", geometry.safeAreaInsets)
        }
    }
}

// MARK: - GeometryReaderDemo4

/// 通过 GeometryReader 可以了解 padding(:) 的默认间距是多少？
///
/// 打印：✨ ["geometry.size", (361.0, 727.0)]
///
/// iPhone 15 Pro:
/// 通过上例可以知道，在不加 padding() 的情况下，屏幕尺寸为 393 * 759
/// 相减可以看出，水平方向上少了 32，垂直方向上也少了 32，说明默认的上下左右间距均为 16。
/// 横竖屏切换，也不改变 padding 的默认值，水平和垂直方向也均为 16
///
/// iPad 12.9-inch:
/// 无论横竖屏，水平和垂直方向也均为 16。
struct GeometryReaderDemo4: View {
    var body: some View {
        VStack {
            GeometryReader { geometry in
                Color.green
                    ._print("geometry.size", geometry.size)
            }
        }
        .padding()
    }
}

// MARK: - GeometryReaderDemo5

struct GeometryReaderDemo5: View {
    var body: some View {
        VStack {
            // GeometryReader 返回的是父 View 建议的尺寸，而不是获取子 View 的尺寸。
            // 所以这里我们想获取 Button 上加的 padding 的默认间距是多少，通过这种方式是得不到的。
            GeometryReader { geometry in
                Button("Hello") {}
                    .padding()
                    .border(.red)
                    ._print("Hello", geometry.size)
            }

            // 这样算是间接获取到了 padding 的默认间距也是 16。应该还有其他更好的办法。
            Button {} label: {
                GeometryReader { geometry in
                    Text("World")
                        ._print("World", geometry.size)
                }
            }
            .padding()
        }
    }
}

// MARK: - GeometryReaderDemo6

/// 在屏幕上绘制一个矩形，宽度和长度为屏幕的一半。
///
/// 将 GeometryReader 作为根节点，它将获得整个屏幕的尺寸（父节点给它建议的尺寸），然后在 closure 中通过 geometry 参数的 size 得到的尺寸也就是屏幕尺寸。
///
/// 设置视图宽度为屏幕宽度的一半还有一个替代方案 (https://www.swiftanytime.com/blog/geometry-reader-in-swiftui)
///     .frame(height: UIScreen.main.bounds.height * (1/2))
/// 但是这样做的缺点是它无法使用不同的方向，它只在纵向的时候才有效。
///
/// 被 GeometryReader 包裹的子视图将可以获得以下信息：
/// - GeometryReader 视图的尺寸（宽高）
/// - safeAreaInset 值。
/// - 局部和全局坐标空间中的框架位置 （TODO：待进一步解释）
///
/// GeometryReader是一个灵活的视图，接管父视图提供的所有可用空间。
///
/// https://medium.com/devtechie/geometryreader-in-swiftui-b888a8ab349f
struct GeometryReaderDemo6: View {
    var body: some View {
        GeometryReader { geometry in // GeometryReader 是内部子视图的父视图，它通过一个 closure 告诉子视图自己的尺寸以及其他相关信息，另外还提供了 frame(in:) 函数。。。
            Rectangle()
                .foregroundStyle(.red)
                .frame(width: geometry.size.width / 2, height: geometry.size.height / 2)
                // 调整位置，居中显示
                .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
        }
    }
}

// MARK: - GeometryReaderDemo7

/// GeometryReader 与 Coordinate Spaces（坐标空间）
///
/// GeometryReader 中可以使用三个坐标空间：
/// - Global（全局）：frame 相对于整个屏幕，比如 ContentView
/// - Local：frame 相对于直接的父视图
/// - Custom：自定义的坐标空间 (通过添加 .coordinateSpace(name: "<name goes here>") 识别一个 view)
/// https://www.swiftanytime.com/blog/geometry-reader-in-swiftui
/// https://www.hackingwithswift.com/books/ios-swiftui/understanding-frames-and-coordinates-inside-geometryreader
/// d
struct GeometryReaderDemo7: View {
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

// #Preview { GeometryReaderDemo1() }
#Preview { GeometryReaderDemo1_1() }
// #Preview { GeometryReaderDemo2() }
// #Preview { GeometryReaderDemo3() }
// #Preview { GeometryReaderDemo4() }
// #Preview { GeometryReaderDemo5() }
// #Preview { GeometryReaderDemo6() }
// #Preview { GeometryReaderDemo7() }
