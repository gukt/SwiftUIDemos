//
//  PopoverDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/1.
//

import SwiftUI

// MARK: - Popover

// Popover 在 iOS 上的表现和 sheet 一样；在 iPad 或 Mac 上弹出层位于屏幕正中间。

// MARK: - PopoverDemo1

// https://developer.apple.com/documentation/swiftui/view/popover(ispresented:attachmentanchor:arrowedge:content:)
struct PopoverDemo1: View {
    @State private var isPopoverPresented = true

    var body: some View {
        Button("Open a popover") {
            isPopoverPresented.toggle()
        }
        .popover(isPresented: $isPopoverPresented) {
            Text("The Popover Content")
        }
    }
}

// MARK: - PopoverDemo2

/// 定义一个数据模型，用于在 popover(item:content:) 中传递数据。
struct PopoverDemo2Model: Identifiable {
    var id: String { message }
    var message: String
}

// https://developer.apple.com/documentation/swiftui/view/popover(item:attachmentanchor:arrowedge:content:)
struct PopoverDemo2: View {
    @State private var model: PopoverDemo2Model?

    var body: some View {
        Button("Open a popover") {
            model = PopoverDemo2Model(message: "Popover Content from State!")
        }
        .popover(item: $model) {
            Text($0.message)
        }
    }
}

// MARK: - Previews

#Preview { PopoverDemo1() }
#Preview { PopoverDemo2() }
