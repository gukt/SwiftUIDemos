//
//  MajidExtensionDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/7/1.
//

import SwiftUI

// MARK: - Introduction

// 目前，我有三个正在进行的 SwiftUI 项目。在这些项目中，我发现自己复制了一些扩展文件，这些文件在任何基于 SwiftUI 的项目中都非常有用。这就是为什么我决定与大家分享有用扩展的小基础。

// MARK: - Helps

struct Item: Identifiable {
    enum ItemType {
        case image
        case text
    }

    let id = UUID()
    let value: String
    let type: ItemType
}

/// 很多时候 View 的最外层往往会包装一层 NavigationView，这里提供一个简单的扩展
extension View {
    func embedInNavigation() -> some View {
        NavigationView { self }
    }
}

// MARK: - MajidExtensionDemo1

/// https://swiftwithmajid.com/2019/12/04/must-have-swiftui-extensions/
struct MajidExtensionDemo1: View {
    let items: [Item] = [
        Item(value: "text", type: .text),
        Item(value: "photo", type: .image)
    ]

    var body: some View {
        List(items) { item in
            if item.type == .image {
                Image(systemName: item.value)
//                return AnyView(Image(systemName: item.value))
            } else {
                Text(item.value)
//                return AnyView(Text(item.value))
            }
        }
    }
}

// MARK: - MajidExtensionDemo2

final class NoteStore: ObservableObject {
    var notes: [String] = ["first", "second"]
}

struct EditView: View {
    @Binding var note: String

    var body: some View {
        TextField("type your note here", text: $note)
            .font(.largeTitle)
    }
}

extension RandomAccessCollection {
    func indexed() -> [(offset: Int, element: Element)] {
        Array(enumerated())
    }
}

// TODO: 看看 Majid 和我实现的版本好像都不能将子 View 中对数据发生的更改传递到父 View
struct MajidExtensionDemo2: View {
    @ObservedObject var store = NoteStore()

    var body: some View {
        NavigationView {
            Form {
                // MARK: Compilation error

//                List(store.notes, id: \.self) { _ in
//                    // EditView 接受一个 Binding 类型参数，如果直接传 note 会报编译错误。
//                    // Compilation error here, EditView needs a binding, but we pass a String
//                    NavigationLink(destination: EditView(note: note)) {
//                        Text(note)
//                    }
//                }

                // Majid 实现的版本
                Section {
                    List(store.notes.indexed(), id: \.1.self) { index, note in
                        NavigationLink(destination: EditView(note: $store.notes[index])) {
                            Text(note)
                        }
                    }
                }

                // 我实现的版本
                List(store.notes.indices, id: \.self) { index in
                    NavigationLink(destination: EditView(note: self.$store.notes[index])) {
                        Text(store.notes[index])
                    }
                }
            }
            .navigationBarTitle("Notes")
        }
    }
}

// MARK: - MajidExtensionDemo3

/// https://swiftwithmajid.com/2019/12/04/must-have-swiftui-extensions/
struct MajidExtensionDemo3: View {
    var body: some View {
        // 必须放在 NavigationView 中 navigationTitle 才生效
//        Text("Hello World!").navigationTitle("Hello")

        // body 里是可以使用语句的，如果这样，最后一定要显式 return 返回 some View
        print("Hello")

        return Text("Hello World!")
            .navigationTitle("Hello")
            .embedInNavigation()
    }
}

// MARK: - Previews

struct MajidExtensionDemos_Previews: PreviewProvider {
    static var previews: some View {
        MajidExtensionDemo1().previewDisplayName("demo1")
        MajidExtensionDemo2().previewDisplayName("demo2")
        MajidExtensionDemo3().previewDisplayName("demo3")
    }
}
