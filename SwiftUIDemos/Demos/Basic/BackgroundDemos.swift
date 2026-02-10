//
//  BackgroundDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/4.
//  Copyright © 2023 Apple. All rights reserved.
//

import SwiftUI

// MARK: - Demo1: background, SafeArea and foregroundColor

/// 演示 background 与安全区域边界之间的关系与设置，并同时设置 foregroundColor，
/// 理解 background 和 foregroundColor 在默认填充区域上的不同。
struct BackgroundDemo1: View {
    var body: some View {
        // Rectange 是一种 Shape，而 Shape 默认是尽可能占更多空间的。
        Rectangle()
            .frame(width: 300)
            // 设置背景颜色。
            // 第一个参数是 ShapeStyle 类型，它可以是：颜色，渐变，图案等。
            // 第二个参数 ignoresSafeAreaEdges 表示是否忽略安全区域边界，
            // 换句话说：指的是不受哪些安全边界的约束，即可以越界的意思，
            // 默认为 all，表示默认可以越过所有安全区域边界去填充，
            // 所以，我们可以看到，屏幕的顶部和底部都被填充为指定的背景颜色了。
            // 如果要限制填充背景时，不要越过安全边界，可以设置 ignoresSafeAreaEdges 为 []
            // ignoresSafeAreaEdges 符合 OptionSet 协议。
            .background(.blue, ignoresSafeAreaEdges: .all)
            // 前景色只对安全区域内有效，
            // 设置为 nil 表示移除前景色，还可以指定为 Color.clear
            // NOTE: foregroundColor 已废弃，请使用 foregroundStyle 代替。
            .foregroundColor(.purple)
    }
}

// MARK: - BackgroundDemo2: 在安全区域以内填充背景

struct BackgroundDemo2: View {
    var body: some View {
        Rectangle()
            // 如果我们不想在安全区以外填充背景色，可以设置 ignoresSafeAreaEdges 为 []
            .background(.gray, ignoresSafeAreaEdges: [])
            .foregroundColor(.purple)
    }
}

// MARK: - BackgroundDemo3: 设置 View 的形状并填充背景色

struct BackgroundDemo3: View {
    var body: some View {
        Label("Like", systemImage: "heart")
            // 为了观察 background 到底是对哪个视图边界生效，此处将 Label 外层套一个边框
            .border(.green)
            .foregroundColor(.white)
            .padding()
            .border(.red)
            // background 会填充到视图的边界。
            // 填充 padding View 的边界，而不是 Label View 的边界。
            .background(.purple)
            // 设置容器形状。
            // 在 background  view 的外层套了一个 containerShape，
            // 所以背景色被限制在 "被修改了形状的视图"（此处为圆角矩形）中
            // TRY: 调换一下 background 和 containerShape 试试，你会看到圆角变为了直角
            .containerShape(RoundedRectangle(cornerRadius: 16))
            .padding()
            .border(.blue)
    }
}

// MARK: - BackgroundDemo4: 忽略安全区域边界实例 2（类似 BackgroundDemo1）

struct BackgroundDemo4: View {
    var body: some View {
        VStack {
            Text("John Joe")
            Text("CEO")
            // 如果没有这个 Spacer， 则 VStack 的大小由两个 Text 所占实际大小决定，
            // 如果加了一个 Spacer，则会底部撑满，直到占满整个垂直区域空间（不会越过安全区域）
            Spacer()
        }
        .padding()
        .border(.black, width: 5)
//        // 虽然 VStack 的内容只显示在安全区域，但是由于 Spacer() 的作用，VStack 实际尺寸是占满屏幕整个高度的
        // 应用背景，由于如果不指定第二个参数，默认是会超出安全区域去填充背景的。
        // 所以我们可以看出，屏幕最上方也被填充了指定的 mint 颜色
        .background(.mint)
        // TRY: 注释掉上面，放开下面这行看看效果变化
        .background(.mint, ignoresSafeAreaEdges: [])
    }
}

// MARK: - BackgroundDemo5: 填充渐变背景示例

/// 填充渐变背景示例
struct BackgroundDemo5: View {
    var body: some View {
        Text("John Joe")
            .padding(30)
            .border(.black, width: 4)
            // 第一个参数是 ShapeStyle 类型，而实现了 ShapeStyle 协议的除了颜色，还有很多其他的，比如：渐变等
            .background(LinearGradient(colors: [.green, .teal], startPoint: .leading, endPoint: .trailing))
    }
}

// MARK: - BackgroundDemo6: 全屏填充渐变色背景示例

struct BackgroundDemo6: View {
    @State private var username = ""

    var body: some View {
        // background 默认只会填充到子视图的 frame 内，如果你的背景大于子视图，可以使用 ZStack 来布局
        ZStack {
            // 显示一个渐变背景
            // LinearGradient 默认仅填充整个屏幕安全区域，非安全区域不会填充。
            LinearGradient(
                colors: [Color.red, Color.blue],
                startPoint: .top, endPoint: .bottom
            )
            // 如果要想跨过非安全区域也去填充，可以使用 ignoresSafeArea modifer
            // 或者应用 edgesIgnoringSafeArea() modifier
            // 或者在 ZStack 上应用 ignoresSafeArea() (请看下面的代码）
            .ignoresSafeArea()

            // 如果不限定 frame 大小，LinearGradient 视图默认是填满整个屏幕安全区域的
            // LinearGradient 没有参数可以控制 ignoreSafeArea， 如果想填充满整个屏幕（包含非安全区域），使用 background modifier 即可
            // .frame(width: 300, height: 200)
            TextField("Your name?", text: $username)
                .padding()
                .textFieldStyle(.roundedBorder)
        }
        // 或者在这里忽略安全区域
        // .ignoresSafeArea()
    }
}

// MARK: - BackgroundDemo11

struct BackgroundDemo11: View {
    var body: some View {
        ZStack {
            Color.teal
            Label("Flag", systemImage: "flag.fill")
                .padding()
                .background(.red)
        }
    }
}

struct BackgroundDemo12: View {
    var label: some View {
        Label("Flag", systemImage: "flag.fill")
            .padding()
    }

    struct Star: View {
        var color: Color

        var body: some View {
            Image(systemName: "star.fill")
                .foregroundStyle(color)
        }
    }

    var body: some View {
        // 这是一个倒梯形路径（Shape）
        let trapezoid = Path { path in
            path.move(to: .zero)
            path.addLine(to: CGPoint(x: 90, y: 0))
            path.addLine(to: CGPoint(x: 80, y: 50))
            path.addLine(to: CGPoint(x: 10, y: 50))
        }

        ZStack {
            Color.teal
            VStack {
                Button {
                    // Answer the call
                } label: {
                    Label("Answer", systemImage: "phone")
                }
                .tint(.green)
                .foregroundStyle(.red)
                
                Button {
                    // Decline the call
                } label: {
                    Label("Decline", systemImage: "phone.down")
                }
                .tint(.red)

                label

                // 如果不指定 background，label 默认只显示前景元素，
                // ZStack 视图层级结构最底层的teal 颜色会透过 label 显示.
                label.background(in: trapezoid)

                label
                    // 控制 label 的前景元素的样式，参数 .background 表示当前上下文的背景样式。
                    // 这里故意搞几个 background 是为了对容易混淆的概念点加深了解。
                    .foregroundStyle(.background)
                    // 使用 Shape 或 InsettableShape 作为背景填充时，还可以通过第一个参数指定要用哪个 ShapeStyle 填充第二个参数 in 指定的 Shape
                    .background(.red, in: trapezoid)

                Label("Flag", systemImage: "flag.fill")
                    .padding()
                    .background()

                Text("ABCDEF")
                    .background(alignment: .leading) { Star(color: .red) }
                    .background(alignment: .center) { Star(color: .green) }
                    .background(alignment: .trailing) { Star(color: .blue) }
            }
        }
    }
}

// MARK: - Previews

#Preview("BackgroundDemo1") { BackgroundDemo1() }
#Preview("BackgroundDemo12") { BackgroundDemo12() }
