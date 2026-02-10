//
//  NavigationStackDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/7.
//

import SwiftUI

// MARK: - Helpers

struct Person2: Hashable, Identifiable {
    let id: Int
    var name: String
}

/// NavigationStack 和之前的 NavigationView 可以保持完美的一致。
///
struct NavigationStackDemo1: View {
    var body: some View {
        NavigationStack { // 👈🏻 将 NavigationView 替换成 NavigationStack 仍然可以工作。
            NavigationLink("Red") { // destination closure
                Text("Color name: Red")
            }
        }
    }
}

// TODO: 写个 demo 试试 NavigationSplitView 的同一列中搜索目的地的具体含义。
/// 如果将一个呈现 value 的 NavigationLink 放错了容器，则第一次呈现页面时就会报如下错误：
/// NavigationLink presenting a value must appear inside a NavigationStack, NavigationSplitView, or List with selection. Link will be disabled.
/// 意思是：如果 NavigationLink 呈现一个值，它必须放在 NavigationStack、NavigationSplitView 或者带 selection 的 List 中（备注：下面有一个还没完成的 demo，需要仔细考虑一下这里讲的场景应该如何使用），Link 将被禁用。
struct NavigationStackDemo1_1: View {
    var body: some View {
        NavigationView { // 👈🏻，我们将呈现一个 value 的 NavigationLink 故意放在了 NavigationView 中而不是 NavigationStack 中看看会有什么反应？
            NavigationLink("Red", value: "Red") // 该 Link 呈灰色，且点击无任何反应。
        }
    }
}

// TODO: 怎么搞？怎么写？有空继续完善。
/// 试试 NavigationLink 仅出现在带 selection 的 List 中的情况。
struct NavigationStackDemo1_1_1: View {
    @State private var colors: [Color] = [.red, .green, .blue]
    @State private var selectedColors: [Color]?

    var body: some View {
        VStack {
            List(selection: $selectedColors) {
                ForEach(colors, id: \.self) { color in
                    NavigationLink(color.description, value: color)
                }
            }
//            .navigationDestination(for: Color.self) { color in
//                Text(color.description)
//            }

            if let selectedColors, !selectedColors.isEmpty {
                List(selectedColors, id: \.self) {
                    Text($0.description)
                }
            }
        }
    }
}

struct NavigationStackDemo1_2: View {
    var body: some View {
        NavigationStack { // 👈🏻，改成 NavigationStack 了
            // 连接不再是 disabled 状态了，但是每次点击后都会报如下错：
            // A NavigationLink is presenting a value of type “Person2” but there is no matching navigationDestination declaration visible from the location of the link. The link cannot be activated.
            // Note: Links search for destinations in any surrounding NavigationStack, then within the same column of a NavigationSplitView.

            // 意思是：有一个 NavigationLink 正在呈现一个类型为 Person2 的值，但是匹配不到 navigationDestination，所以这个 Link 不能被激活。（这个类似于 Web 中的事件冒泡，子节点抛出某个事件，父节点处理这个事件。）
            //
            // NavigationLink 一旦点击后，就会搜索 NavigationStack 中的 destination，然后在 NavigationSplitView 的同一列中搜索目的地。
            NavigationLink("Red", value: "Red")
        }
    }
}

struct NavigationStackDemo1_3: View {
    var body: some View {
        NavigationStack {
            NavigationLink("Red", value: "Red")
                // NOTE：实际应用中，navigationDestination 一般不会直接作为 NavigationLink 父 View，而是位于比 NavigationLink 高好几层的层级上，这里只是为了演示简简洁这么写的。
                .navigationDestination(for: String.self) { colorName in
                    Text("Color name: \(colorName)")
                }
        }
    }
}

/// 可以使用多个 navigationDestination 处理不同类型的 NavigationLink 中的 value。
struct NavigationStackDemo1_4: View {
    let colors: [Color] = [.red, .orange, .yellow, .green, .blue, .cyan, .purple]
    let names = ["John", "Jack", "Tom"]

    var body: some View {
        NavigationStack {
            List {
                ForEach(names, id: \.self) {
                    NavigationLink($0, value: $0)
                }

                Section("Colors") {
                    ForEach(colors, id: \.self) {
                        NavigationLink($0.description, value: $0)
                    }
                }
            }
            .navigationDestination(for: String.self) { name in
                Text("User name: \(name)")
            }
            .navigationDestination(for: Color.self) { color in
                color
                    .ignoresSafeArea() // 忽略安全边界，让颜色可以全屏填充
                    .overlay {
                        Text("Color name: \(color.description)")
                    }
            }
        }
    }
}

/// 通过使用 @Environment(\.dismiss) private var dismiss 程序性返回上一页。
struct NavigationStackDemo2: View {
    struct ColorDetail: View {
        var name: String
        @Environment(\.dismiss) private var dismiss

        var body: some View {
            VStack {
                Text("Color name: \(name)")
                Button("Go back (Programatically)") {
                    dismiss()
                }
            }
        }
    }

    var body: some View {
        NavigationStack {
            NavigationLink("Red", value: "Red")
                .navigationDestination(for: String.self) { colorName in
                    ColorDetail(name: colorName)
                }
        }
    }
}

/// 通过使用 @Environment(\.dismiss) private var dismiss 程序性返回上一页。
struct NavigationStackDemo3: View {
    struct ColorDetail: View {
        var name: String
        @Environment(\.dismiss) private var dismiss

        var body: some View {
            VStack {
                Text("Color name: \(name)")
                Button("Go back") {
                    dismiss()
                }
            }
        }
    }

    struct ColorRow: View {
        @Binding var color: Color?

        var body: some View {
            let _ = Self._printChanges()

            if let color {
                Text(color.description)
            } else {
                Text("Color was deleted")
            }
        }
    }

    @State private var colors: [Color] = [.red, .green, .blue]

    func bindingColor(by description: String) -> Binding<Color?> {
        .init {
            colors.first { $0.description == description }
        } set: { _ in
//            if $0 == nil { // Remove color
//                colors.removeAll { $0.description == description }
//            } else {
//                if let index = colors.first(where: { $0.description == description }) {
//                    colors[index] = $0!
//                }
//            }
        }
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach($colors, id: \.self) { color in
                    NavigationLink(value: color.wrappedValue) {
                        ColorRow(color: bindingColor(by: color.wrappedValue.description))
                    }
                }
            }
            .navigationDestination(for: Color.self) { color in
                ColorDetail(name: color.description)
            }
        }
    }
}

/// NavigationStack 是一个视图，它用来显示根视图，并使您能够在根视图上呈现其他视图。
///
struct NavigationStackDemo20: View {
    private var persons: [Person2] = [
        .init(id: 1, name: "John"),
        .init(id: 2, name: "Jack")
    ]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(persons) { person in
                        NavigationLink(person.name) {
                            Text(person.name)
                        }
                    }
                }

                ForEach(persons) { person in
                    // 如果 NavigationLink 所在我 NavigationStack 中没有找到能够处理 NavigationLink 指定数据类型匹配的 NavigationDestination，那么点击 NavigationLink 时，会报错：
                    NavigationLink(person.name, value: person)
                }
            }
        }
    }
}

// #Preview { NavigationStackDemo1() }
// #Preview { NavigationStackDemo1_1() }
// #Preview { NavigationStackDemo1_1_1() }
// #Preview { NavigationStackDemo1_2() }
// #Preview { NavigationStackDemo1_3() }
// #Preview { NavigationStackDemo1_4() }
// #Preview { NavigationStackDemo2() }
#Preview { NavigationStackDemo3() }
#Preview { NavigationStackDemo20() }
#Preview { NavigationStackDemo20() }
#Preview { NavigationStackDemo20() }
#Preview { NavigationStackDemo20() }
