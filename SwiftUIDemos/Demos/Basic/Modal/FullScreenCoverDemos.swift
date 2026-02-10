//
//  FullScreenCoverDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/1.
//

import SwiftUI

// MARK: FullScreenCoverDemo1

/// 最简单的 fullScreenCover 使用方式
struct FullScreenCoverDemo1: View {
    @State private var isPresented = false

    var body: some View {
        Button("Present") {
            isPresented.toggle()
        }
        .fullScreenCover(isPresented: $isPresented) {
            Text("Full Screen Cover")
        }
    }
}

/// 关闭 FullScreenCover。
///
/// 和 sheet 类似，不同的是 sheet 提供默认的手势下滑关闭，而 FullScreenCover 需要程序性关闭。
/// 程序性关闭和 sheet 相同，要么通过 Binding<Bool> 值，要么通过从环境变量中取得 dismiss，然后利用它来关闭当前正在展现的 Presentation（FullScreenCover）。
struct FullScreenCoverDemo2: View {
    @State private var isPresented = false

    var body: some View {
        Button("Present") {
            isPresented.toggle()
        }
        .fullScreenCover(isPresented: $isPresented) {
            Text("Full Screen Cover (Click me to dismiss)")
                .onTapGesture {
                    // 由于本例比较简单，没有使用自定义的 View 来作为 Presentation 页面视图
                    // 而是直接写的，我们可以利用闭包可以访问上层变量的特性，直接操作 isPresented 来关闭 FullScreenCover。
                    isPresented.toggle()
                }
        }
    }
}

// MARK: - Previews

#Preview("FullScreenCoverDemo1") { FullScreenCoverDemo1() }
#Preview("FullScreenCoverDemo2") { FullScreenCoverDemo2() }
