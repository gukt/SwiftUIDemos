//
//  ContainerRelativeShapeDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/9/21.
//

import SwiftUI

// MARK: - ContainerRelativeShapeDemo1

/// 演示：使用 ContainerRelativeShape 可以自动计算内部容器的圆角半径，以适应外部容器的圆角保持均匀好看。
/// 本示例来自于： https://holyswift.app/containerrelativeshape-swiftui-tutorial/
struct ContainerRelativeShapeDemo1: View {
    var body: some View {
        VStack {
            // 如果是个多层圆角嵌套的视图层级结构，如果圆角大小都是相同的，则看起来会很不协调
            Text("Example 1")
                .bold()
                .padding(22)
                .background(.red, in: RoundedRectangle(cornerRadius: 30))
                .padding(5)
                .background(.black, in: RoundedRectangle(cornerRadius: 30))
                .padding(5)
                .background(.green, in: RoundedRectangle(cornerRadius: 30))
                .padding(5)
                .background(.yellow, in: RoundedRectangle(cornerRadius: 30))
                .padding(5)
                .background(.blue, in: RoundedRectangle(cornerRadius: 30))

            // 如果想多层圆角整体保持均匀分布，应该是越往内部半径越小
            // 本例使用 hardcode 的半径，最后终于得到了我们想要的效果
            // 但是，这里的 hardcode 就有问题，
            // 如果最外层的容器大小是因设备而尺寸不同，从而圆角半径也不同在呢么办呢？
            // 那么就用到下面示例中的 ContainerRelativeShape 了，它可以自动计算圆角半径
            Text("Example 2")
                .bold()
                .padding(22)
                .background(.red, in: RoundedRectangle(cornerRadius: 14))
                .padding(5)
                .background(.black, in: RoundedRectangle(cornerRadius: 18))
                .padding(5)
                .background(.green, in: RoundedRectangle(cornerRadius: 22))
                .padding(5)
                .background(.yellow, in: RoundedRectangle(cornerRadius: 26))
                .padding(5)
                .background(.blue, in: RoundedRectangle(cornerRadius: 30))

            Text("Example 3")
                .bold()
                .padding(22)
                .background(ContainerRelativeShape().fill(.red))
                .padding(5)
                .background(ContainerRelativeShape().fill(.black))
                .padding(5)
                .background(ContainerRelativeShape().fill(.green))
                .padding(5)
                .background(ContainerRelativeShape().fill(.yellow))
                .padding(5)
                .background(ContainerRelativeShape().fill(.blue))
                // TRY：调整这里的圆角半径，
                // 内部的 ContainerRelativeShape 就会自动计算各自应该显示多大的半径
                .background(.clear, in: RoundedRectangle(cornerRadius: 30))
        }
        .padding()
    }
}

// MARK: - ContainerRelativeShapeDemo2

/// 演示了 containerShape 配合 ContainerRelativeShape
///
/// NOTE: containerShape 和 contentShape 拼写容易混淆，但他俩有着本质的不同
/// - containerShape 和 ContainerRelativeShape 配合使用的，用以指定容器形状
struct ContainerRelativeShapeDemo2: View {
    var body: some View {
        VStack {
            Text("Example 1")
                .padding()
                .foregroundColor(.white)
                .background(.orange)
                .background(ContainerRelativeShape())
                .padding()
                .background(.red)
                // Documentation：Sets the container shape to use for any container relative shape within this view.
                // 用于设置此视图内部的所有 ContainerRelativeShape 的容器形状。
                // 简单来说，该修改器的参数用来指定一个 Container Shape (容器形状），
                // 如果该视图内部有任何的 ContainerRelativeShape，它们都会参考 containerShape 指定的这个形状来显示圆角
                // ContainerRelativeShape 会自动匹配外部容器的形状，让自身的圆角和 containerShape 指定的 Shape 的形状更匹配，视觉上看起来更均匀，这种自动计算并决定内部圆角显示多大的效果是我们 hard code 很难达到的。
                // 参考 ``ContainerRelativeShapeDemo1``
                .containerShape(RoundedRectangle(cornerRadius: 30))

            Text("Example 2")
                .padding()
                .foregroundColor(.white)
                .background(.orange)
                .background(ContainerRelativeShape())
                .padding()
                // 如果我们不用 containerShape 而是直接填充一个圆角背景，则内部的 ContainerRelativeShape 就会显示为矩形
                .background(RoundedRectangle(cornerRadius: 30))
        }
    }
}

// MARK: - Previews

#Preview("demo1") { ContainerRelativeShapeDemo1() }
#Preview("demo2") { ContainerRelativeShapeDemo2() }
