//
//  StackoverflowWeirdAnimationDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/29.
//

import SwiftUI

/// 这是一个和怪异的动画问题，我们借助分析它的怪异行为，来充分理解 SwiftUI 的动画机制。
///
/// 初始显示时，显示一个按钮，按钮文字为 Start（符合预期）
/// 点击按钮，Circle 出现，并且开始显示动画（符合预期）
///
/// https://stackoverflow.com/questions/70818476/swiftui-withanimation-inside-conditional-not-working
struct StackoverflowWeirdAnimationCase1: View {
    @State var radius = 50.0
    @State var running = false
    let animation = Animation.linear(duration: 1).repeatForever(autoreverses: true)

    var body: some View {
        VStack {
            Button(running ? "Stop" : "Start") {
                running.toggle()
                print("\(Mirror(reflecting: self.body))")
            }
            .border(.gray)

            if running {
                Circle()
                    .fill(.blue)
                    .frame(width: radius * 2, height: radius * 2)
                    .onAppear {
                        withAnimation(animation) {
                            self.radius = 100
                        }
                    }
                    .border(.gray)
            }
        }
    }
}

/// Stackoverflow 上用户提问的怪异的动画。
///
/// 怪异行为：无论点击多少次，动画都不会执行
///
/// https://stackoverflow.com/questions/70818476/swiftui-withanimation-inside-conditional-not-working
struct StackoverflowWeirdAnimationCase2: View {
    @State var radius = 50.0
    @State var running = false
    let animation = Animation.linear(duration: 1).repeatForever(autoreverses: false)

    var body: some View {
        VStack {
            Button(running ? "Stop" : "Start") {
                running.toggle()
            }
            if running {
                Circle()
                    .fill(.blue.opacity(0.2))
                    .frame(width: radius * 2, height: radius * 2)
            }
        }
        // `onAppear` moved from `Circle` to `VStack`.
        .onAppear {
            withAnimation(animation) {
                self.radius = 100
            }
        }
    }
}

/// https://stackoverflow.com/questions/70818476/swiftui-withanimation-inside-conditional-not-working
struct StackoverflowWeirdAnimationCase3: View {
    @State var radius = 50.0
    @State var running = true // <- This now starts as `true`
    let animation = Animation.linear(duration: 1).repeatForever(autoreverses: false)

    var body: some View {
        VStack {
            Button(running ? "Stop" : "Start") {
                running.toggle()
            }
            if running {
                Circle()
                    .fill(.blue.opacity(0.2))
                    .frame(width: radius * 2, height: radius * 2)
            }
        }
        .onAppear {
            withAnimation(animation) {
                self.radius = 100
            }
        }
    }
}

struct StackoverflowWeirdAnimationDemos_Previews: PreviewProvider {
    static var previews: some View {
        StackoverflowWeirdAnimationCase1().previewDisplayName("case1")
        StackoverflowWeirdAnimationCase2().previewDisplayName("case2")
        StackoverflowWeirdAnimationCase3().previewDisplayName("case3")
    }
}
