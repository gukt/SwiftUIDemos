//
//  DevTechieContainerRelativeShapeDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/9/18.
//

import SwiftUI

// https://www.devtechie.com/community/public/posts/231522-containerrelativeshape-in-swiftui-ios-14

/**
 ContainerRelativeShape 是 iOS14 引入的。
 
 ContainerRelativeShape 是一个特殊的 Shape，主要用于 Widget 中，它可以聪明地自动适配 Widget 的圆角大小，改为和 Widget 圆角匹配的最佳效果。
 
 官方的解释是：A shape that is replaced by an inset version of the current container shape. If no container shape was defined, is replaced by a rectangle.

 意思是：ContainerRelativeShape 是一个 Shape 对象，它会被自动替换为 “自身 shape 的 Inset 版本”的 Shape，如果没有应用
 
 */

struct DevTechieContainerRelativeShapeDemo1: View {
    var body: some View {
        Text("DevTechie")
            .font(.largeTitle)
            .padding()
            .background(.white, in: RoundedRectangle(cornerRadius: 20))
            .padding(5)
            .background(.mint, in: RoundedRectangle(cornerRadius: 20))
            .padding(5)
            .background(.orange, in: RoundedRectangle(cornerRadius: 20))
            .padding(5)
            .background(.indigo, in: RoundedRectangle(cornerRadius: 20))
    }
}

struct DevTechieContainerRelativeShapeDemo2: View {
    var body: some View {
        Text("DevTechie")
            .font(.largeTitle)
            .padding()
            .background(ContainerRelativeShape().fill(.white))
            .padding(5)
            .background(ContainerRelativeShape().fill(.mint))
            .padding(5)
            .background(ContainerRelativeShape().fill(.orange))
            .padding(5)
            .background(.indigo, in: RoundedRectangle(cornerRadius: 20))
    }
}

struct DevTechieContainerRelativeShapeDemos_Previews: PreviewProvider {
    static var previews: some View {
        DevTechieContainerRelativeShapeDemo1().previewDisplayName("demo1")
        DevTechieContainerRelativeShapeDemo2().previewDisplayName("demo2")
    }
}
