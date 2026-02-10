//
//  BorderDemosConentView.swift
//  AppSample
//
//  Created by ktgu on 2023/6/4.
//  Copyright © 2023 Apple. All rights reserved.
//

import SwiftUI

// MARK: - BorderDemo1

struct BorderDemo1: View {
    var body: some View {
        Text("Purple border outside the view bounds.")
            // 第一个参数是 ShapeStyle 类型，
            // 我们一般不直接使用 ShapeStyle 而是使用它的具体的类型，比如颜色 Color, 渐变或 Shape 等
            .border(.purple, width: 4)
    }
}

// MARK: - BorderDemo2

struct BorderDemo2: View {
    var body: some View {
        Text("Purple border outside the view bounds.")
            .padding(10)
            // 在 Padding view 的外层加一个边框，
            // SwiftUI 中加的 modifier 都会成为被修饰 view 的父级
            // 最终的视图层次结构为：border > padding > Text
            .border(.purple, width: 4)
    }
}

// MARK: - BorderDemo3

struct BorderDemo3: View {
    var body: some View {
        VStack {
            Text("Hello")

            // stroke 或 strokeBorder 是用于描边的，但它们只应用于 Shape
            //            Text("Hello").stroke(.red) // ❌ Error: Value of type 'Text' has no member 'stroke'

            // 使用 border 为 Text 设置边框，默认宽度为 1，也可以指定 width 参数
            Text("Hello")
                .padding()
                .border(.red)

            // 对于上一个 Text，可以看的出：border 是在边框内部绘制的
            Text("Hello")
                .padding()
                .border(.red, width: 10)

            // 同时设置前景色，背景色，边框
            Text("Hello")
                .padding()
                .border(.red, width: 10)
                .foregroundColor(.blue)
                .background(.green)
        }
    }
}

// MARK: - Previews

struct BorderDemos_Previews: PreviewProvider {
    static var previews: some View {
        BorderDemo1().previewDisplayName("demo1")
        BorderDemo2().previewDisplayName("demo2")
        BorderDemo3().previewDisplayName("demo3")
    }
}
