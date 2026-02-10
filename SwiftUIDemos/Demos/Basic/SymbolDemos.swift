//
//  SymbolDemosContentView.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/9.
//

import SwiftUI

// MARK: - SFSymbolDemo1

struct SFSymbolDemo1: View {
    var body: some View {
        VStack(spacing: 20) {
            // SwiftUI 为视图提供了一种便捷的方式来组合和嵌套视图层次结构。
            // 当您将两个 Text 视图使用加号运算符连接在一起时，SwiftUI 会将它们合并为一个新的视图层次结构。
            // 这样的结果是一个 TupleView，其中包含两个 Text 视图。
            Text("Hello") + Text(" World")

            // Image 和 Text 不能用 + 运算符
            //            Error: Cannot convert value of type 'Image' to expected argument type 'Text'
            //            Text("Hello") + Image(systemName: "heart")
            //                + Text(" World")

            // 这里的 Foo 和 Bar 会显示在两行
            TupleView((
                Text("Foo"),
                Text("Bar")
            ))

            // heart icon
            Image(systemName: "heart")

            // SF Symbol 还可以通过插值，和字符串进行拼接，插入到字符串内部去
            Text("Hello \(Image(systemName: "heart")) World")

            // 但是要想在内部给 heart icon 添加颜色后再通过插值到字符串中，就出错了：
            // 'appendInterpolation' is unavailable: Unsupported type for interpolation, see LocalizedStringKey.StringInterpolation for supported types.
            // Text("Hello \(Image(systemName: "heart").foregroundColor(.red)) World")
        }
    }
}

//  MARK: - SFSymbolDemo2

struct SFSymbolDemo2: View {
    var body: some View {
        Group {
            Image(systemName: "pencil.tip.crop.circle.badge.plus")
            Image(systemName: "pencil.tip.crop.circle.badge.minus")
        }
        // 设置 Symbol 渲染模式，分别有四种渲染模式。
        //            static let hierarchical: SymbolRenderingMode
        //            一种将符号呈现为多层的模式，对前景样式应用不同的不透明度。
        //            static let monochrome: SymbolRenderingMode
        //            一种将符号呈现为填充前景样式的单层的模式。
        //            static let multicolor: SymbolRenderingMode
        //            一种将符号呈现为具有继承样式的多层的模式。
        //            static let palette: SymbolRenderingMode
        //            一种将符号呈现为多个图层的模式，对图层应用不同的样式。
        // NOTE：不同模式对应的直观效果，可以 SF Symbol App 点击右边的 "笔刷" 然后设置后查看。
        .symbolRenderingMode(.multicolor)
        .imageScale(.large)

        // TODO: 应该还有其他的方式设置多彩 Symbol
    }
}

/// 使用各种视图修改器修改 Symbol 图片的表现。
/// symbolVariant 可以设置 circle 和 fill 变体
/// 如果要设置 Symbol 的颜色，可以使用 foregroundStyle
/// 如果要设置 Symbol 的大小，可以使用 imageScale 或 font(:)
struct SFSymbolDemo3: View {
    var body: some View {
        List {
            Image(systemName: "checkmark")
            Image(systemName: "checkmark")
                .foregroundColor(.accentColor)
            Image(systemName: "checkmark")
                .foregroundColor(.accentColor)
                .font(.largeTitle)
            Image(systemName: "checkmark")
                .symbolVariant(.circle)
            Image(systemName: "checkmark")
                .symbolVariant(.circle)
                .imageScale(.large)
            Image(systemName: "circle")
                .imageScale(.large)
                .foregroundStyle(.secondary)
            Image(systemName: "checkmark")
                .symbolVariant(.circle)
                .symbolVariant(.fill)
                .imageScale(.large)
                .foregroundStyle(Color.accentColor)
        }
    }
}

// MARK: - Previews

struct SymbolDemos_Previews: PreviewProvider {
    static var previews: some View {
        SFSymbolDemo1().previewDisplayName("demo1")
        SFSymbolDemo2().previewDisplayName("demo2")
        SFSymbolDemo3().previewDisplayName("demo3")
    }
}
