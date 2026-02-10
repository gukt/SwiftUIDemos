//
//  TransitionDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/21.
//

import SwiftUI

/// SwiftUI 默认使用淡入淡出动画过渡。
struct TransitionDemo1: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            Button(action: {
                withAnimation {
                    self.isButtonVisible.toggle()
                }
            }) {
                Text("Press me")
            }

            Spacer()

            // 当 isButtonVisible 为 false 时，下面的这个 Button 会淡出并消失。
            // 当 isButtonVisible 为 true 时，按钮淡入显示出来。
            if isButtonVisible {
                Button(action: {}) {
                    Text("Hidden Button")
                }
            }
        }
    }
}

struct TransitionDemo1_1: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            // VStack 中的元素默认居中（水平和垂直方向都居中），
            // 当最下面的 button 消失时，它原来占用的位置就腾出来了，所以上面这个 “Press me” Button 会动画过渡到新的位置。
            Button(action: {
                withAnimation {
                    self.isButtonVisible.toggle()
                }
            }) {
                Text("Press me")
            }

            // 当 isButtonVisible 为 false 时，下面的这个 Button 会淡出并消失。
            // 当 isButtonVisible 为 true 时，按钮淡入显示出来。
            if isButtonVisible {
                Button(action: {}) {
                    Text("Hidden Button")
                }
            }
        }
    }
}

#Preview { TransitionDemo1() }
#Preview { TransitionDemo1_1() }
