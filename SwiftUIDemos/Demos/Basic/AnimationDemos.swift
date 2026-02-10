//
//  AnimationDemosContentView.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/5.
//

import SwiftUI

// MARK: - AnimationDemo1

struct AnimationDemo1: View {
    @State private var isPlaying: Bool = false

    var body: some View {
        // 当 View 的状态发生变更时，SwiftUI 立即更新受影响的 Views，
        // 所以，在本例中，如果我们更改了 isPlaying 的值，那么依赖它的 View 有：
        // Image，Button，Circle 等都会理解更新视图
        // Swift 的动画机制就是控制，哪些变化是需要动画的，哪些不需要。
        VStack {
            Text("默认的按钮效果")

            Button(isPlaying ? "Pause" : "Play") {
                // 由于这里没有使用 withAnimation 显式的控制动画，
                // 所以当该按钮点击时，本按钮上的文本会直接变更，不会有动画过渡
                isPlaying.toggle()
            }

            Text("点击下面这个按钮试试，所有依赖 isPlaying 状态变量的视图都有动画过渡效果")
            Button(isPlaying ? "Pause" : "Play") {
                // 如果你想平滑的过渡效果，你可以通过将状态变更的代码包裹在 withAnimation 函数里，
                // 在动画函数的尾随闭包内部对状态进行更改，SwiftUI 就会为任何依赖于包装值的东西设置动画。
                // 以告诉 SwiftUI 所有依赖这个状态的 View 需要动画过渡。
                // 下面的 isPlaying 状态变更逻辑被包装在 withAnimation 函数的尾随闭包里，并设定了 1 秒动画，
                // 点击该 Button 后，会发现上面的 Button 和下面 Image 的切换都有过渡效果了，并持续三秒。
                // 因为它们都依赖于 isPlaying 这个状态值
                withAnimation(.easeInOut(duration: 1)) {
                    isPlaying.toggle()
                }
            }

            Circle()
                .foregroundColor(.blue)
                .frame(width: 100, height: 100)
                .scaleEffect(isPlaying ? 1 : 1.5)
                // 由于这里使用了 animation 来指定隐式动画，所以第一个按钮虽然没有动画过渡，
                // 但第一个按钮点击后，该 Circle 的 scale 和 opacity 会进行动画过渡的。
                .animation(.easeInOut(duration: 3), value: isPlaying)
                .onTapGesture {
                    // isPlaying 的变更没有放在 withAnimation 中，
                    // 所以第一个和第二个按钮的 label 会立即发行变化(没有动画），但 circle 仍然是动画过渡的（因为它要用了隐式动画）
                    isPlaying.toggle()
                }
                .padding()
        }
        .padding()
        .background(isPlaying ? .white : .gray.opacity(0.2)) // Transitions with animation.
    }
}

// MARK: - Previews

struct AnimationDemos_Previews: PreviewProvider {
    static var previews: some View {
        AnimationDemo1().previewDisplayName("demo1")
    }
}
