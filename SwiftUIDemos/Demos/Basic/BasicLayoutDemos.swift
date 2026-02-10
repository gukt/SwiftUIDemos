//
//  BasicLayoutDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/1.
//

import SwiftUI

// MARK: - Helpers

private struct CalendarView: View {
    var body: some View {
        Image(systemName: "calendar")
            .resizable()
            .frame(width: 50, height: 50)
            .padding()
            .background(Color.red)
            .cornerRadius(10)
            .foregroundColor(.white)
    }
}

// MARK: - BasicLayoutDemo1

struct BasicLayoutDemo1: View {
    var body: some View {
        // 显示 SF Symbol 中的一个日历图标
        Image(systemName: "calendar")
            // 设置 resizingMode 为 stretch（即为拉伸），以适应其父级空间大小
            // 该 modifier 是在 Image 扩展的，
            .resizable()
            // 我们希望 Icon 大小为 50 * 50，
            // 但如果没有上面的 resizable() 图标大小是不会变化的, 因为 frame 是 Image 的父级 View，
            // 而子 View 仍然还是自己决定自己的大小，除非使用了 resizable() modifier
            .frame(width: 50, height: 50)
            // 这个 padding 是加载 50 * 50 frame 外层的
            .padding()
            // 添加背景色就可以看的出来
            .background(Color.red)
            // 以指定半径的圆角裁剪子 View 的边框
            .cornerRadius(10)
            // 设置内部图表颜色为白色
            .foregroundColor(.white)
    }
}

// MARK: - BasicLayoutDemo2

struct BasicLayoutDemo2: View {
    var body: some View {
        // Stack 并不会拉升自己来占据父级（ContentView，占据全屏的空间）所有空间
        // 他们会根据子 View 的大小来调整自己的大小。
        // NOTE：从 Preiview 的 Selectable 模式显示的蓝色边框线可以看出，
        HStack(alignment: .top) {
            VStack {
                CalendarView()
                Spacer()
            }
            // 我们也能设定 VStack  在水平方向上如何放置它的子 Views
            VStack(alignment: .leading) {
                Text("Event title").font(.title)
                Text("Location")
            }
            Text("Event title").font(.title)
            Spacer()
        }.padding()
    }
}

// MARK: - BasicLayoutDemo3

struct BasicLayoutDemo3: View {
    struct EventHeader: View {
        var body: some View {
            HStack(spacing: 15) {
                CalendarView()
                VStack(alignment: .leading) {
                    Text("Event title").font(.title)
                    Text("Location")
                }
                Spacer()
            }
        }
    }

    var body: some View {
        VStack {
            EventHeader()
            Spacer()
        }.padding()
    }
}

// MARK: - Previews

#Preview { BasicLayoutDemo1() }
#Preview { BasicLayoutDemo2() }
#Preview { BasicLayoutDemo3() }
