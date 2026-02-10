//
//  I18nDemosContentView.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/11.
//

import SwiftUI

// MARK: - LocalizationDemo1

/// 国际化示例
///
/// See also:
/// - https://juejin.cn/post/7182566469526372389
struct LocalizationDemo1: View {
    var s1: String = "Hello World"
    // 为什么可以直接从 “字符串字面量” 赋值给 LocalizedStringKey 呢？
    // 这是因为：LocalizedStringKey 遵循了 ExpressibleByStringInterpolation 协议，而 ExpressibleByStringInterpolation 协议遵循了 ExpressibleByStringLiteral 协议。
    var s2: LocalizedStringKey = "Hello World"

    // 定义一个计算属性，将本地化字符分隔后返回数组
//    var steps: [String] {
//        // 先取出不同语言对应的字符串
//        var steps = LocalizedStringKey("steps")
    ////        var stringSteps = String(localized: LocalizedStringResource(stringInterpolation: "steps"))
//    }

    var body: some View {
        Form {
            Section {
                // 很多新手在这里会糊涂，认为这里指定的是什么字符串，界面上就会原样显示
                // 实际上，SwiftUI 会在编译时，自动将这里传入的字符串字面量转换为 LocalizedStringKey 类型变量
                // 在 XCode 中点击 "Jump to Definition" 就可以看出，它调用的是 public init(_ key: LocalizedStringKey, tableName: String? = nil, bundle: Bundle? = nil, comment: StaticString? = nil) 初始化器，
                // 新手（包括我）犯理解错误的根源在于从传统的其他语言中带来的思维定势
                // 传统语言或框架，字符串默认就是字符串，如果需要对该字符串进行本地化的显示支持，一定要额外加点什么
                // 但 SwiftUI 采用了相反的策略，在 SwiftUI 中，视图中的所有字符串文字都是可自动本地化的。
                // 你输入的每个字符串字面量，他都当成可以去本地化字符串表中去查找的 key，
                // 如果找到对应语言的显示文本，则显示那个对应语言的翻译后的文本；
                // 如果找不到，就原样显示指定的字符串字面量
                // 试一试：你可以增加一个 "!" 试试看界面上的显示发生了什么变化？
                Text("Hello World")
                    // 这里单独设置一下语言为中文，为了测试该 Text View 的显示
                    .environment(\.locale, .init(identifier: "zh"))

                Text("Hello World")
                    // 这里单独设置一下语言为中文，为了测试该 Text View 的显示
                    .environment(\.locale, .init(identifier: "en"))

                // 类似于 Text，其他像 Toggle、Picker 都提供了 LocalizedStringKey 类型的参数
                // 这里也是直接传入字符串字面量，编译器会自动将其转换为 LocalizedStringKey 类型
                Toggle("Hello World", isOn: Binding { true } set: { _, _ in })
            }

            Section {
                // 如果你不想让编译器自动转换，你可以将其转换为 String 类型或使用 String 类型的变量
                Text(String("Hello World"))
                Text("Hello World" as String)
                Text(s1)

                // 以下等效
                Text("Hello World")
                // LocalizedStringKey 可以通过 String 类型参数构造，
                Text(LocalizedStringKey("Hello World"))
                // 但 String 没有构造函数可以通过传入 LocalizedStringKey 参数进行构造:
                // Text(String(s2))  // 👈🏻 No exact matches in call to initializer
                Text(LocalizedStringKey(s1))
                Text("Hello World")
                Text("Hello World" as LocalizedStringKey)
                Text(s2)

                // String 和 LocalizedStringKey 不能强制互转
                // Text(s1 as LocalizedStringKey) // 👈🏻 Cannot convert value of type 'String' to type 'LocalizedStringKey' in coercion
                // Text(s2 as String) // 👈🏻 Cannot convert value of type 'LocalizedStringKey' to type 'String' in coercion
            }

            Section {
                List {
                    Text("Steps")
                    Text("Steps" as String)
                }

                List {
//                    Text(LocalizedStringKey("Steps").self.)
                    Text("Steps" as String)
                }
            }
        }
    }
}

// MARK: - LocalizationDemo2

struct LocalizationDemo2: View {
    // TODO: 继续理解这里，还没搞明白
//    var steps = String(localized: LocalizedStringResource(stringLiteral: "Steps"))

    // @available(macOS 12, iOS 15, tvOS 15, watchOS 8, *)
    var steps = String(localized: String.LocalizationValue("Steps"))

    var body: some View {
        List(steps.split(separator: "|"), id: \.self) {
//            Text("###\(step.trimmingCharacters(in: .whitespacesAndNewlines))###")
            // 把上面那行换成先用变量接收
            let trimmedStep = $0.trimmingCharacters(in: .whitespaces)
            // NOTE：加前后 # 是为了看清楚有没有空格
            Text("#\(trimmedStep)#")
        }
    }
}

// MARK: - Previews

struct LocalizationDemos_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            LocalizationDemo1()
            LocalizationDemo2()
        }
        .environment(\.locale, Locale(identifier: "zh"))
    }
}
