//
//  MajidAnimationDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/29.
//

import SwiftUI

// MARK: - Notes

/// 显式动画与隐式动画：
///    SwiftUI 中有两种类型的动画。显式和隐式。
///    隐式动画是您使用修饰符指定的动画.animation()。
///    每当视图上的可动画参数发生更改时，SwiftUI 就会从旧值动画到新值。
///    一些可设置动画的参数包括大小、偏移、颜色、比例等。
///    显式动画是用闭包指定的动画withAnimation { ... }。只有那些依赖于 withAnimation 闭包内更改的值的参数才会被动画化。

// MARK: - MajidAnimationDemo1

/// 当视图状态发生变化时，SwiftUI 会更新视图结构，对于插入或移除的 View，SwiftUI 会自动为它们应用默认的淡入淡出效果。
///
/// https://swiftwithmajid.com/2019/06/26/animations-in-swiftui/
struct MajidAnimationDemo1: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            Button {
                // 显式动画，为了看的清动画表现，这里设置动画时长为 5 秒
                // NOTE：如果这里没有将状态变更放在 withAnimation 内部，而是直接设置状态变量时，“Hidden Button” 就会立即消失，不会有动画过渡。
                withAnimation(.easeInOut(duration: 5)) {
                    self.isButtonVisible.toggle()
                }
            } label: {
                Text("Press me")
            }

            // 由于 isButtonVisible 状态发生了变化，则 VStack 中的子 View 也会发生变化（被显式出来或被移除也是变化）
            if isButtonVisible {
                // 当 isButtonVisible 为 false 时:
                //
                // 该 Button 会消失，但消失时，会有一个淡出的动画效果，不是立即消失
                // 该 Button 淡出过程中位置并没有发生变化，是在原位慢慢淡出的。
                // 但此时，它在 VStack 容器中实际上已经不占位了，所以上面的 Press Me 按钮的最终位置实际上是要下移的
                // 所以，仔细观察可见，上面的 Press Me 按钮会在下面按钮淡出过程中，逐步动画过渡到新的位置。
                //
                // 当 isButtonVisible 为 true 时:
                // Hidden Button 按钮会淡入显示出来（NOTE：在 Canvas Preview 中是立即显示出来的，你可以在模拟器或真机查看淡入效果）
                // 由于 "Hidden Button" 显示出来后，它在 VStack 的垂直方向要占据它应有的空间，所以 Press Me 的最终位置是要上移的，
                // 所以，我们可以观察到：Hidden Button 淡入的过程中，Press Me 会逐步动画过渡上移。
                Button(action: {}) {
                    Text("Hidden Button")
                }
            }
        }
        .font(.largeTitle)
    }
}

// MARK: - MajidAnimationDemo2

/// https://swiftwithmajid.com/2019/06/26/animations-in-swiftui/
struct MajidAnimationDemo2: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            Button(action: {
                self.isButtonVisible.toggle()
            }) {
                Text("Press me")
            }

            // 由于点击上面的按钮直接变更了 isButtonVisible，而没有使用 withAnimation，
            // 所以下面这个 Button 会立即消失，而没有淡出动画效果
            // NOTE：**这里和作者说的效果不一样**，实际测试下来发现：当条件为 true 时，Hidden Button 会立即显示出来，并没有动画过渡（Preview：iPhone 14 Pro)
            if isButtonVisible {
                Button(action: {}) {
                    Text("Hidden Button")
                }.animation(.easeInOut(duration: 5), value: isButtonVisible)
            }
        }
        .font(.largeTitle)
    }
}

// MARK: - MajidAnimationDemo3

/// 在 Binding 类型的变量上可以调用 animation 函数并指定 animation 相关参数
/// 这样，所有依赖于该状态变量的 View 都会进行动画过渡
///
/// https://swiftwithmajid.com/2019/06/26/animations-in-swiftui/
struct MajidAnimationDemo3: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            // 还有一种用法，就是在 Binding 类型变量上调用 animation 函数
            // 该函数指定一个 animation，但 binding 值发生变更时，该指定的 animation 会被执行
            Toggle(isOn: $isButtonVisible.animation(.easeInOut(duration: 5))) {
                Text("Show/Hide button")
            }

            if isButtonVisible {
                // 显示/移除 Hidden Button 时，会有淡入淡出效果
                // NOTE: 和 demo1 不同的是，本 demo 可以在 Preview 中看到淡入淡出效果，而 demo1 仅在真机或模拟器上可以看出动画效果，这可能是 Preview 的一些问题吧？谁知道原因还请告诉我？
                Button(action: {}) {
                    Text("Hidden Button")
                }
            }
        }
        .font(.largeTitle)
    }
}

// MARK: - Previews

struct MajidAnimationDemos_Previews: PreviewProvider {
    static var previews: some View {
        MajidAnimationDemo1().previewDisplayName("Demo1")
        MajidAnimationDemo2().previewDisplayName("Demo2")
        MajidAnimationDemo3().previewDisplayName("Demo3")
    }
}
