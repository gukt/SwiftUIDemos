//
//  SpacerDemosContentView.swift
//  AppSample
//
//  Created by ktgu on 2023/6/4.
//  Copyright © 2023 Apple. All rights reserved.
//

import SwiftUI

// MARK: - SpacerDemo1

struct SpacerDemo1: View {
    var body: some View {
        // HStack（或 VStack）有个 spacing 参数，表示子 View 之间的间距，默认为 nil（填充系统默认只，一般为 8）
        HStack {
            Text("Foo")
            Text("Bar")
        }.border(.red)
    }
}

// MARK: - SpacerDemo2

struct SpacerDemo2: View {
    var body: some View {
        // 在 HStack 或 VStack 中，使用 spacer 可以占满剩余空间
        // 如果有多个 spacer，则每个 spacer 会平分剩余空间。
        HStack {
            Text("Foo")
            Spacer()
            Text("Bar")
            Spacer()
        }.border(.red)
    }
}

// MARK: - SpacerDemo3

struct Box: View {
    var label: String = "1"
    var width: Double = 50
    var height: Double = 50

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 0)
                .frame(width: width, height: height)
                .foregroundColor(.blue)
            Text(label)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.white)
        }
    }
}

/// 模拟 CSS flex 布局中的 justify-content 的几个布局
struct SpacerDemo3: View {
    var body: some View {
        VStack {
            // 模拟 CSS flex 布局中的 justify-content: space-around;
            HStack {
                Spacer()
                Box(width: 100)
                Spacer()
                Spacer()
                Box(width: 100)
                Spacer()
                Spacer()
                Box(width: 100)
                Spacer()
            }

            // 模拟 CSS flex 布局中的 justify-content: space-around;
            HStack {
                Spacer()
                Box(width: 100)
                Spacer()
                Box(width: 100)
                Spacer()
                Box(width: 100)
                Spacer()
            }

            // 模拟 CSS flex 布局中的 justify-content: space-between;
            HStack {
                Box(width: 100)
                Spacer()
                Box(width: 100)
                Spacer()
                Box(width: 100)
            }
        }
        .background(.gray)
    }
}

// MARK: - Previews

struct SpacerDemos_Previews: PreviewProvider {
    static var previews: some View {
        SpacerDemo1().previewDisplayName("demo1")
        SpacerDemo2().previewDisplayName("demo2")
        SpacerDemo3().previewDisplayName("demo3")
    }
}
