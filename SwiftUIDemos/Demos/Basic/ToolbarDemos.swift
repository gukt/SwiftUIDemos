//
//  ToolbarDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/12/7.
//

import SwiftUI

// MARK: - ToolbarDemo1

/// ToolbarDemo1。
///
/// toolbar 中如果放入了过多的 items，多余的将会自动折叠到一个省略号图标表示的菜单中。
/// 至于要放多少个，取决于 navigationTitle 被缩小为 inline 模式显示在 toolbar 上后，还剩余多少空间。
///
/// TRY: 可以更改 navigationTitle 的文字长度看看有没有更多的 toolbar items 被折叠
struct ToolbarDemo1: View {
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            List {
                Label("Hello", systemImage: "globe")
            }
            .searchable(text: $searchText)
            .navigationTitle("Search")
            .toolbar { toolbarContent }
        }
    }

    @ToolbarContentBuilder var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .automatic) {
            Button("Action 1") {}
        }
        ToolbarItem {
            Button("Action 2") {}
        }
        ToolbarItem {
            Button("Action 3") {}
        }
        ToolbarItem {
            Button("Action 4") {}
        }
        ToolbarItem {
            Button("Action 4") {}
        }
    }
}

// MARK: - ToolbarDemo2

struct ToolbarDemo2: View {
    @State private var searchText = ""

    @ToolbarContentBuilder
    var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .navigation) {
            Button("Navigation") {}
        }
        #if os(iOS)
        ToolbarItem(placement: .topBarLeading) {
            Button("Leading") {}
        }
        ToolbarItem(placement: .topBarTrailing) {
            Button("Trailing") {}
        }
        #endif

        ToolbarItem(placement: .keyboard) {
            Button("keyboard") {}
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Label("Hello", systemImage: "globe")
            }
            .searchable(text: $searchText)
            .navigationTitle("Search")
            .toolbar { toolbarContent }
        }
    }
}

/// 隐藏 toolbar
struct ToolbarDemo3: View {
    @State private var toolbarVisible: Visibility = .visible

    var body: some View {
        NavigationStack {
            // NOTE: 如果设置为 Color.clear 不能响应 onTapGesture
            Color.black
                // Expands the view out of its safe area.
                // 将 View 扩展到安全区域之外。
                .ignoresSafeArea()
                .onTapGesture {
                    toolbarVisible = toolbarVisible == .hidden ? .visible : .hidden
                }
                .toolbar {
                    ToolbarItem(placement: .destructiveAction) {
                        Button("Delete", systemImage: "trash", role: .destructive) {}
                            // NOTE：由于上面的不管设置 placement 为 destructiveAction 还是在 Button 上设置 role 为 destructive 都不能让按钮显示为红色，所以这里通过 tint 来让删除按钮变为红色。
                            .tint(.red)
                    }
                    ToolbarItem(placement: .bottomBar) {
                        HStack {
                            Button("New Reinder", systemImage: "plus") {}
                            Spacer()
                            Button("Share", systemImage: "square.and.arrow.up") {}
                        }
                    }
                }
                .toolbar(toolbarVisible, for: .bottomBar, .navigationBar)
        }
    }
}

// #Preview { ToolbarDemo1() }
// #Preview { ToolbarDemo2() }
// #Preview { ToolbarDemo3() }
