//
//  FormDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/3.
//

import SwiftUI

// TODO: https://stackoverflow.com/questions/65776988/how-to-scroll-a-form-to-a-specific-ui-element-in-swiftui

/// ScrollView, Form 和 List 这三个都有滚动行为，如果你同时使用两个在同一个页面中，将会发生滚动冲突，这将会导致内部的滚动视图无法显示。为了避免这种冲突，你可以对滚动视图内部的滚动视图 设置 frame 高度。

// MARK: - FormDemo1

struct FormDemo1: View {
    var body: some View {
        VStack {
            // 由于 Form 使用最多的垂直距离，所以会将 Header 和 Footer 顶到最上面和最下面，页面中间的位置全部被 Form 占据。
            Text("Header")
            Form {
                // 放入 Section 中的内容会作为一组单独显示，和其他组在视觉上有间隔
                Section("Section 1") {
                    Label("Hello", systemImage: "heart")
                    Label("Hello", systemImage: "heart")
                }

                // Group 并没有视觉上的间隔，这个名字容易造成误解。
                Group {
                    Label("Hello", systemImage: "heart")
                    Label("Hello", systemImage: "heart")
                }

                ForEach(1 ..< 11) {
                    Label($0.formatted(), systemImage: "heart")
                }

                Section("Section 2") {
                    Label("Hello", systemImage: "heart")
                    Label("Hello", systemImage: "heart")
                }
            }
            Text("Footer")
        }
    }
}

// MARK: - FormDemo2

struct FormDemo2: View {
    var body: some View {
        // 如果整个页面没有什么东西需要放在顶部或底部固定，就不需要这个 VStack 了
        VStack { // 👈🏻 多余的
            Form {
                ForEach(1 ..< 11) {
                    Label($0.formatted(), systemImage: "heart")
                }
            }
        }
    }
}

// MARK: - FormDemo3

/// 冲突：ScrollView 中使用 Form。
///
/// 将 Form 或 List 直接放入 ScrollView 中，将什么都显示不出来。
/// 这是因为 Form 只有确定了它的高度，它才知道怎么垂直滚动。如果它只是被放到页面中，由于屏幕高度是可知的，但是一旦将其放入 ScrollView，高度将是无限的，此时 Form 就不知道自己的高度了
struct FormDemo3: View {
    var body: some View {
        ScrollView {
            Form { // 无法显示，因为 Form 无法确定高度，对于 List 也是同样的道理。
                ForEach(1 ..< 11) {
                    Label($0.formatted(), systemImage: "heart")
                }
            }

            Button("Next Step") {}
        }
    }
}

// MARK: - FormDemo3_1

/// 对 ScrollView 中的 Form 设定高度，就可以工作了。不过有一点点武断，我们如何知道设定合适的高度呢？
/// 比如，我们想 Form 占据屏幕除显示一些必要的信息以外的剩余高度呢？
struct FormDemo3_1: View {
    var body: some View {
        ScrollView {
            Form {
                ForEach(1 ..< 11) {
                    Label($0.formatted(), systemImage: "heart")
                }
            }
            .frame(height: 300) // 👈🏻 指定了高度就可以显示了

            Button("Next Step") {}
                .buttonStyle(.borderedProminent)
        }
    }
}

// MARK: - FormDemo3_2

/// 冲突：List 中使用 Form
struct FormDemo3_2: View {
    var body: some View {
        List {
            Form {
                ForEach(1 ..< 11) {
                    Text($0.formatted())
                }
            }
        }
    }
}

// MARK: - FormDemo3_3

/// Form 中使用 List 是不冲突的
/// 具体为什么呢？
struct FormDemo3_3: View {
    var body: some View {
        Form {
            List {
                ForEach(1 ..< 11) {
                    Text($0.formatted())
                }
            }
            Spacer() // 你可能会想像 Stack 中那样通过 Spacer 占据所有垂直会水平方向上的剩余空间，但实际上，在 Form 或 List 里这里用的 Spacer() 只是作为 From 中的一行而已。
            Button("Next Step") {}
        }
    }
}

// MARK: - FormDemo3_3_1

/// 这样改一下就可以了。
struct FormDemo3_3_1: View {
    var body: some View {
        VStack {
            Form {
                List {
                    ForEach(1 ..< 11) {
                        Text($0.formatted())
                    }
                }
            }
            Spacer()
            Button("Next Step") {}
        }
    }
}

// MARK: - FormDemo3_4

/// 冲突：ScrollView 中嵌套 List，List 将会显示不出来，这和 ScrollView 中其纳入 Form 的冲突是一样的。
struct FormDemo3_4: View {
    var body: some View {
        ScrollView {
            List { // 👈🏻 不会显示，除非你为其指定高度。
                ForEach(1 ..< 11) {
                    Text($0.formatted())
                }
            }
            Button("Next Step") {} // 只会显示这个按钮
        }
    }
}

// TODO: 这个没用，待用作其他
struct FormDemo4: View {
    var body: some View {
        Text("Hello")
    }
}

// #Preview { FormDemo1() }
// #Preview { FormDemo2() }
// #Preview { FormDemo3() }
// #Preview { FormDemo3_1() }
// #Preview { FormDemo3_2() }
// #Preview { FormDemo3_3() }
// #Preview { FormDemo3_3_1() }
// #Preview { FormDemo3_4() }
// #Preview { FormDemo3_2() }
#Preview { FormDemo4() }
