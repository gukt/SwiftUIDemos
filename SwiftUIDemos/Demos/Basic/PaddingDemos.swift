//
//  PaddingDemosContentView.swift
//  AppSample
//
//  Created by ktgu on 2023/6/4.
//  Copyright © 2023 Apple. All rights reserved.
//

import SwiftUI

// MARK: - PaddingDemo1

/// EdgeInsets 是由 Edge 和 Insets 两个单词组合而成，其中 edge 表示边缘，insets 表示插入或嵌入，可以理解成 web 中经常说的 padding（内边距） 或 margin（外边距）
///
/// 我们经常需要在一个 View 的四周（四个边缘或部分边缘）插入一些间距，以让外观显示的更好看一些，padding(_ edges:) 视图修改器就是帮我们在被修饰的视图四周插入这些空白区域的。padding
///
/// 在 SwiftUI 中，EdgeInsets 用于描述视图的边界插入，即在视图的边缘周围插入的空白区域。通过调整这些插入的大小，可以控制视图内容与其边界之间的间距。
///
/// EdgeInsets 结构体中的四个属性分别表示了不同边缘的插入大小，具体如下：
/// - top：表示视图顶部边缘与内容之间的嵌入大小。
/// - leading：表示视图前导边缘（通常是左边缘）与内容之间的嵌入大小。
/// - bottom：表示视图底部边缘与内容之间的嵌入大小。
/// - trailing：表示视图尾随边缘（通常是右边缘）与内容之间的嵌入大小。
///
/// 通过组合这些边缘插入的值，可以控制视图内容的位置和间距。
/// 除了 padding(_ insets:) 外，我们还可以使用 padding(_ edges: _ length:) 来定义间距。
struct PaddingDemo1: View {
    var body: some View {
        VStack {
            Text("Hello, SwiftUI!")
                .font(.title)
                .background(.purple)
                .padding(EdgeInsets(top: 10, leading: 20, bottom: 10, trailing: 20))
                .border(.red)
                // 除了 padding(_ insets:) 外，我们还可以使用 padding(_ edges: _ length:) 来定义间距。以下是使用案例
                .padding(.horizontal, 10)
                .border(.orange)
                .padding(.vertical, 10)
                .border(.purple)
                .padding(.leading, 10)
                .border(.blue)

            Text("Welcome to SwiftUI")
                .font(.headline)
                .background(.purple)
                .padding(EdgeInsets(top: 0, leading: 50, bottom: 0, trailing: 50))
                .background(.blue)
        }
    }
}

// MARK: - PaddingDemo2

/// 介绍 scenePadding 的简单使用。
/// .scenePadding(_ :) 使用适合当前场景的量向此视图的指定边缘添加指定类型的填充。
/// 也就是说，它也是在被修饰视图的四周添加填充用的。
/// 参数 edges 的类型是 Edge.Set，它是一个 OptionSet 类型，表示边缘的集合（也就是说该参数用以指定在哪些边缘上添加填充，可以是一个或多个边缘）
struct PaddingDemo2: View {
    var body: some View {
        VStack {
            Text("hello")
                .border(.red)
                .padding()
                .border(.blue)

            Text("hello")
                .border(.red)
                .scenePadding(.all)
                .border(.blue)

            Text("hello")
                .border(.red)
                .scenePadding(.minimum, edges: .all)
                .border(.blue)

            Text("hello")
                .border(.blue)
        }
    }
}

// MARK: - Previews

#Preview { PaddingDemo1() }
#Preview { PaddingDemo2() }
