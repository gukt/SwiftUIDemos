//
//  MajidSFSymbolDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/7/1.
//

import SwiftUI

// MARK: - MajidSFSymbolDemo1

/// Majid: Apple 为我们提供了一组可在所有平台上使用的不同图标，称为 SF Symbols。SF Symbols 包包含超过 3200 个图标，我们可以使用它们来可视化应用程序中的不同状态和操作。
///
/// 几个简单的例子
///
/// https://swiftwithmajid.com/2021/12/21/sf-symbols-in-swiftui/
struct MajidSFSymbolDemo1: View {
    var body: some View {
        VStack {
            // SwiftUI 使用 systemName 参数进行 SF 符号查找
            Image(systemName: "doc.on.doc")
            
            // 可以使用字符串插值将 SF 符号显示为任何文本的一部分
            Text("Super star \(Image(systemName: "star"))")
            
            // 另一个与 SF Symbols 配合良好的 SwiftUI 视图是Label,
            // 标签视图包含文本和图像，并根据当前上下文显示它们
            // 所谓 “根据当前上下文显示”，意思是，它会根据其所在容器，决定自己到底怎么显示，是文本和图像都显示还是只显示部分
            // 比如，在 List 中，图标显示在文本前面；而作为 Menu 项，图标会显示在文本后面。
            Label("Remove", systemImage: "trash")
            
            // MARK: 造型选择
            
            Image(systemName: "doc.on.doc")
                .foregroundColor(.red)

            Text("Super star \(Image(systemName: "star"))")
                .foregroundStyle(.secondary)
            
            // MARK: 更改 SF 符号大小
            
            Button(role: .destructive, action: {}) {
                Label("Remove", systemImage: "trash")
            }
            .font(.title3)
            
            Button(role: .destructive, action: {}) {
                Label("Remove", systemImage: "trash")
            }
            .imageScale(.large)
        }
    }
}

// MARK: - MajidSFSymbolDemo2

struct MajidSFSymbolDemo2: View {
    var body: some View {
        // SwiftUI 足够聪明，当 Image 作为 tab 选项的图标时，即使我们没有指定
        TabView {
            HStack {
                // heart 符号默认是长这样子的（线框型的）
                Image(systemName: "heart")
                // SF 符号包为我们提供了许多不同的变种图标。例如，垃圾桶图标带有填充、圈出、平方和斜线版本。
                // 您可以通过提供专用的符号名称来定义所需的变量。
                // .fill 后缀是填充
                Image(systemName: "heart.fill")
                
                // MARK: symbolVariant modifier
                
                VStack {
                    // SwiftUI 还提供了 symbolVariant 修饰符，可以指定变体
                    Image(systemName: "heart").symbolVariant(.fill)
                    // 如果符号名称里指定了 fill 变体，再应用 symbolVariant 为 none，是不会显示为线框型的。
                    Image(systemName: "heart.fill").symbolVariant(.none)
                    
                    // 有些符号还有 circle，square，rectange，slash 等变体
                    Image(systemName: "heart").symbolVariant(.circle)
                    Image(systemName: "heart").symbolVariant(.rectangle)
                    Image(systemName: "heart").symbolVariant(.square)
                    Image(systemName: "heart").symbolVariant(.slash)
                    // 有些符号不具有的变体，如果你指定了，是不起作用的，小壁虎没有 .circle 变体
                    Image(systemName: "lizard").symbolVariant(.circle)
                }
                
                // MARK: 渲染模式
                
                // SF Symbols 支持四种渲染模式，允许您自定义 SwiftUI 为其着色的方式:
                // 单色：一种将符号渲染为填充颜色的单层的模式。
                // Multicolor：此方法将符号生成为具有继承样式的多个图层。
                // 分层：一种模式将符号渲染为不同的图层，并对前景样式应用不同的不透明度。
                // 调色板：一种将符号渲染为多个图层的方法，并使用不同的样式作为图层。
                VStack(spacing: 8) {
                    // 从 SF Symbol 中可以查到：该符号适用于：单色，分层和调色盘渲染模式
                    
                    // 不应用前景色时
                    Image(systemName: "doc.on.doc.fill")
                    
                    // 应用前景色，可以改变符号的整体颜色（包括所有分层）
                    Image(systemName: "doc.on.doc.fill")
                        .foregroundColor(.green)
                    
                    // 在分层渲染模式下应用前景色
                    Image(systemName: "doc.on.doc.fill")
                        .foregroundColor(.green)
                        .symbolRenderingMode(.hierarchical)
                    
                    // 如果我们要对不同层使用不同颜色渲染，则需要在调色盘模式下渲染
                    Image(systemName: "doc.on.doc.fill")
                        .foregroundStyle(.red, .blue)
                        .symbolRenderingMode(.palette)
                    
                    // 该符号是多色符号，但如果不指定渲染模式为 multicolor，它默认显示为单色的
                    Image(systemName: "calendar.badge.plus")
                    // 指定了渲染模式为多色模式，那么他就会按多色模式显示
                    Image(systemName: "calendar.badge.plus")
                        .symbolRenderingMode(.multicolor)
                    // 按单色着色，所有图层都会着色为指定的颜色
                    Image(systemName: "calendar.badge.plus")
                        .foregroundColor(.purple)
                    // 按多色模式渲染，指定前景色不会生效
                    Image(systemName: "calendar.badge.plus")
                        .foregroundStyle(.blue)
                        .symbolRenderingMode(.multicolor)
                    
                    Text("Super star \(Image(systemName: "star"))")
                        .foregroundStyle(.secondary)

                    Button(role: .destructive, action: {}) {
                        Label("Remove", systemImage: "trash")
                    }
                    .imageScale(.large)
                }
            }
            .font(.largeTitle)
            .tabItem {
                // 这里我们并没有指定为填充型（heart.fill)，但 SwiftUI 足够聪明，它会使用填充型的符号，因为苹果觉得：没有人比我更懂设计。😁
                Image(systemName: "heart")
            }
            
            HStack {
                Image(systemName: "trash")
                Image(systemName: "trash.fill")
            }
            .tabItem {
                Image(systemName: "trash")
            }
        }
    }
}

// MARK: - Previews

struct MajidSFSymbolDemos_Previews: PreviewProvider {
    static var previews: some View {
        MajidSFSymbolDemo1().previewDisplayName("demo1")
        MajidSFSymbolDemo2().previewDisplayName("demo2")
    }
}
