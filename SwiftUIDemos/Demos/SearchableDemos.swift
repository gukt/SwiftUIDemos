//
//  SearchableDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/21.
//

import SwiftUI

struct SearchableDemo101: View {
    @State private var searchText:String = ""
    
    var body: some View {
        NavigationStack {
            Text("Hello")
                .searchable(text: $searchText)
        }
    }
}

/// searchable 视图修改器的基础用法。
/// searchable 必须放到 NavigationStack 或 NavigationView 中才能显示出来。
/// 当搜索框聚焦时，navigationTitle 和 toolbar 均不显示，
/// 因为搜索框会动画过渡到标题栏 上显示，并在搜索框后面显示一个 取消 按钮。
struct SearchableDemo1: View {
    @State private var searchText = ""
    @State private var searching: Bool = false;
    @Environment(\.isSearching) private var isSearching

    var body: some View {
        NavigationStack {
            Text("No Content, isSearching: \(searching)")
                .searchable(text: $searchText)
                .navigationTitle("Search")
                .onChange(of: isSearching) { newValue in
                    searching = newValue
                }
        }
    }
}

// TODO: 搞一个新的，验证如何当搜索框聚焦和失去焦点时，如何同步动画显示页面中的内容。

/// https://stackoverflow.com/questions/73182474/swiftui-fix-animation-jump-when-using-searchable-without-a-list
/// https://www.reddit.com/r/SwiftUI/comments/n7rjmj/how_can_i_accomplish_this_search_bar_transition/
struct SearchableDemo2: View {
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            VStack {
                // 搜索框永远在最上面，并且默认底部留有一定的间隙。页面中的内容（比如这里的 VStack 内容会显示在搜索框下面。
                // 当搜索框动画过渡到 toolbar 区域时，由于页面留下来的空隙，VStack 内容会往上移动，但是默认没有动画，看起来很生硬（突然蹦到新的位置的）。
                Text("Header")
                Text("No Content")
                Spacer()
            }
            .searchable(text: $searchText)
            .navigationTitle("Search")
        }
    }
}

// TODO: Search Tokens

/// https://www.swiftyplace.com/blog/search-tokens-swiftui-how-to-implement-advanced-search-in-ios-and-macos
struct SearchableDemo3: View {
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            Text("No Content")
                .searchable(text: $searchText)
                .navigationTitle("Search")
        }
    }
}

// MARK: - SearchableDemo11

/// 如何读取 searchable 当前是否处于搜索状态。
///
/// searchable 一定要出现在 NavigationView 或 NavigationStack 中，不然它不会显示出来。
/// 使用 searchable 并传递一个 Binding<String> 变量即可实现搜索功能。
struct SearchableDemo11: View {
    @State private var searchText = ""
    // 从环境变量中读取 isSearching 变量，该变量指示当前是否处于搜索状态（包括获得焦点也算时处于搜索状态）
    @Environment(\.isSearching) var isSearching: Bool

    var body: some View {
        NavigationStack {
            VStack {
                List {
                    // 这里的 isSearching 感受不到变化的，
                    // 必须是 searchable 所在视图层级结构中的子 View 中才能获取到。
                    if isSearching {
                        Text("Searching")
                    } else {
                        Text("Not Searching")
                    }

                    // 这个 SearchStatus 里可以响应到 isSearching 的变化。
                    SearchStatus()
                }
                .searchable(text: $searchText)
            }
        }
    }

    // 如果 SearchStatus 出现在 searchable 的视图层级结构中，那么它就可以从环境变量中响应到 isSearching 的变化。
    struct SearchStatus: View {
        @Environment(\.isSearching) var isSearching: Bool

        var body: some View {
            if isSearching {
                Text("Searching")
            } else {
                Text("Not Searching")
            }
        }
    }
}

// MARK: - Previews

#Preview("101") { SearchableDemo101() }
// #Preview { SearchableDemo1() }
// #Preview { SearchableDemo2() }
//#Preview("SearchableDemo1") { SearchableDemo1() }
//#Preview { SearchableDemo1() }
//#Preview { SearchableDemo1() }
//#Preview { SearchableDemo1() }
//#Preview { SearchableDemo1() }
//#Preview { SearchableDemo1() }
//#Preview { SearchableDemo1() }
// #Preview { SearchableDemo11() }
