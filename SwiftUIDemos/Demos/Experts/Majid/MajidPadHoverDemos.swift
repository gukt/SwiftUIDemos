//
//  HoverDemo1.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/29.
//

import SwiftUI

// MARK: - MajidPadHoverDemo1

/// https://swiftwithmajid.com/2020/03/25/hover-effect-in-swiftui/
struct MajidPadHoverDemo1: View {
    @State private var isHovered = false

    var body: some View {
        VStack {
            Text("Hello World!")
                // 在 iPadOS 上支持触摸，它引入了 onHover 和 hoverEffect 修饰符来帮助我们使用触控板和鼠标支持
                // hoverEffect 是定义在 View 上的，因此我们可以在任何 View 上应用该修改器
                // 如果 hoverEffect 没提供任何参数，则使用 HoverEffect.automatic 效果，
                // 除此以外，还有两外两个：lift 和  highlight
                // 真实的效果请在 iPad 模拟其上查看（需要打开模拟器顶部的那个小太阳图标，一起用对触控板和鼠标的支持）
                .hoverEffect(.lift)

            // 使用 hoverEffect 可以方便地使用 SwiftUI 提供给我们的标准悬停效果
            // 如果你觉得标准悬停效果不符合你的要求，SwiftUI 还贴心地为我们提供了 onHover 修改器
            // 我们可以在 onHover 里修改状态变量，然后配合 animation 或 withAnimation 让 SwiftUI 进行自定义的动画过渡
            // 使用 onHover 更改状态变量，配合隐式动画，实现自定义悬浮效果
            Image(systemName: "heart")
                .scaleEffect(isHovered ? 2 : 1)
                .animation(.default, value: isHovered)
                .onHover { isHovered in
                    self.isHovered = isHovered
                }

            // 使用 onHover 配合显式动画，实现自定义悬浮效果
            Image(systemName: "heart")
                .foregroundColor(isHovered ? .red : .blue)
                .onHover { isHovered in
                    withAnimation(.default) {
                        self.isHovered = isHovered
                    }
                }
        }
    }
}

// MARK: - Previews

struct HoverDemo1_Previews: PreviewProvider {
    static var previews: some View {
        MajidPadHoverDemo1()
    }
}
