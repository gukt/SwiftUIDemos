//
//  ConditionalViewModifierDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/7/2.
//

import SwiftUI

// MARK: Helps

extension View {
    @ViewBuilder func when(_ condition: Bool) -> some View {
        if condition {
            self
        }
    }

    @ViewBuilder func when<Content: View>(_ condition: Bool, _ content: Content) -> some View {
        if condition {
            content
        } else {
            self
        }
    }

    // TODO: 以下这两个能不能合并？ orElse 允许不指定
    @ViewBuilder func when<Content: View>(_ condition: Bool = true, @ViewBuilder _ content: (Self) -> Content) -> some View {
        if condition {
            content(self)
        } else {
            self
        }
    }

    @ViewBuilder func when<Content: View>(_ condition: () -> Bool, @ViewBuilder content: (Self) -> Content) -> some View {
        if condition() {
            content(self)
        } else {
            self
        }
    }

    // NOTE：trueContent, falseContent 的命名从官方借鉴过来的。见：https://developer.apple.com/documentation/swiftui/viewbuilder/buildeither(second:)
    @ViewBuilder func when(_ condition: Bool,
                           @ViewBuilder _ trueContent: (Self) -> some View,
                           @ViewBuilder orElse falseContent: (Self) -> some View) -> some View
    {
        if condition {
            trueContent(self)
        } else {
            falseContent(self)
        }
    }

    @ViewBuilder func ifPresent<T>(_ value: T?, @ViewBuilder content: (Self, T) -> some View) -> some View {
        if let value = value {
            content(self, value)
        } else {
            self
        }
    }
}

extension Bool {
    static var iOS15: Bool {
        guard #available(iOS 15, *) else { return false }
        return true
    }
}

/// TODO： 在写完本 demos 之后发现官方似乎有提供一些方法，待研究，是否能达到这里需要达到的预期？官网文档：https://developer.apple.com/documentation/swiftui/viewbuilder/buildeither(second:)
/// 里面有一系列的：buildIf，buildEither 等静态方法。
///
/// See also:
///  - https://georgegarside.com/blog/ios/swiftui-if-and-if-let-in-viewbuilder-view-modifiers-and-functions
/// - https://www.avanderlee.com/swiftui/conditional-view-modifier/
/// - https://stackoverflow.com/questions/57467353/conditional-property-in-swiftui
struct ConditionalViewModifierDemo1: View {
    var showTrailing = true
    var showLeading = true
    var showBadge = true
    var subtitle: String? = "Hello SwiftUI"
    var titleColor: Color? = Color.purple

    var body: some View {
        List {
            Section("仅条件判断是否显示") {
                if showBadge { Text("Hello 1") }

                // 等效于使用 when，但实际上仅用于条件判断，使用 when 并没多少意义，反而不如 if 好用
                Text("Hello 1").when(showBadge)
            }

            Section("if ... else") {
                // 假设有一个这样的 View，我们希望指定的条件成立时才显示 badge
                Text("Hello 2").badge(1)

                // 可以用 if ，但之前的 Text("Foo") 要复制一遍，这里的 Text("Hello") 很短，那如果是非常长呢？
                // 你也许会说，如果很长，把它们抽取到一个 func、计算属性、 或子 View 中不就可以了？
                // 没错，你的确可以这么做，而且 SwiftUI 也鼓励我们这么做，
                // 但如果不大不小，也不具备通用性，而且你抽取的 func 或计算属性已经够多了，不想为这些不大不小的 View 片段再做任何包装时，
                // 扩展一个方法， 在方法内部指定条件判断，也许是个不错的例子
                // 你可能会说只要把 badge 的值设为 "" 或为 0，就不会显示了
                // 这里仅仅是为了演示，如果你要附加其他更复杂的 View modifier 呢？
                if showBadge {
                    Text("Hello 2").badge(1)
                } else {
                    Text("Hello 2")
                }

                // 我们在 View 上扩展一个方法，它接受一个闭包，用以指定当条件成立时要做什么
                Text("Hello 2").when(showBadge) {
                    // 这里 $0 表示调用 when 的 View，
                    // 表示条件成立时，我们会在当前 View 上应用一个 badge modifier
                    $0.badge(1)
                }
            }

            Section("Guard #available") {
                // 但如果我们想在使用 when 来判断 #available 条件，会发生编译错误。
                // 编译错误：#available may only be used as condition of an 'if', 'guard' or 'while' statement
                // 因为 #available 只能用在 if、guard 或 while 语句中
                //            Text("Foo").when(#available(iOS 13.0, *) {
                //                $0.badge(1)
                //            }

                // 难道就只能使用 if 等判断语句了？这样 Text("Hello") 就又要重复写了
                if #available(iOS 13.0, *) {
                    Text("Hello 3").badge(1)
                } else {
                    Text("Hello 3")
                }

                // 我们可以改造一下，将条件判断写入 when 的闭包中就可以了
                Text("Hello 3").when(true) {
                    if #available(iOS 13.0, *) {
                        $0.badge(1)
                    }
                }
                // 将 when 扩展方法的第一个参数默认值设为 true
                Text("Hello 3").when {
                    if #available(iOS 13.0, *) {
                        $0.badge(1)
                    }
                }

                // 灵感来自：https://www.avanderlee.com/swiftui/conditional-view-modifier/
                Text("Hello 3").when {
                    guard #available(iOS 14, *) else { return false }
                    return true
                } content: {
                    $0.badge(1)
                }

                Text("Hello 3").when {
                    guard #available(iOS 14, *) else { return false  }
                    return true
                } content: {
                    $0.badge(111)
                }

                // 上面的写法还是不太易读，如果代码总导出充斥这样的判断，代码会很难读，且冗长、重复
                // 我们可以有两种方法解决，一种是定义 func，另一种将这个 func 扩展为 Bool 的一个静态计算属性
                // 使用函数，已经很简单了。
                Text("Hello 3").when(iOS14) {
                    $0.badge(4)
                }

                Text("Hello 3").when(.iOS15) {
                    $0.badge(5)
                }
            }

            Section("orElse") {
                Text("Hello 4").when(true) {
                    $0.foregroundColor(.red)
                } orElse: {
                    $0.foregroundColor(.blue)
                }
            }

            // 用于检测值有没有
            Section("ifPresent") {
                // 不用扩展时这么写
                if let subtitle = subtitle {
                    VStack(alignment: .leading) {
                        Text("Hello 5")
                            // More modifiers omitted...
                            .foregroundColor(.blue)
                            .fontWeight(.medium)

                        Text(subtitle)
                            .font(.caption)
                    }
                } else {
                    Text("Hello 5")
                        // More modifiers omitted...
                        .foregroundColor(.blue)
                        .fontWeight(.medium)
                }

                // 使用扩展时会简约的多，而且不会存到到处复制 View
                Text("Hello 5")
                    // More modifiers omitted...
                    .foregroundColor(.blue)
                    .fontWeight(.medium)
                    .ifPresent(subtitle) { view, value in
                        VStack(alignment: .leading) {
                            view
                            Text(value)
                                .font(.caption)
                        }
                    }

                // 有时候需要多个"检测值“的情况，用 ifPresent 可以连续调用，而不会增多层级和分支判断
                Text("Hello 5")
                    // More modifiers omitted...
                    // 虽然 foregroundColor 支持当 color 为 nil 时 foregroundColor 不生效
                    // 这里只是演示：当你想要在其他不支持通过 nil 来判断是否应用 modifier 的场景
                    .ifPresent(titleColor) { $0.foregroundColor($1) } // <- Here
                    .foregroundColor(.blue)
                    .fontWeight(.medium)
                    .ifPresent(subtitle) { view, value in // <- Here
                        VStack(alignment: .leading) {
                            view
                            Text(value)
                                .font(.caption)
                        }
                    }

                // 这里的条件使用的是扩展在 Bool 上的计算属性 iOS15
                // 我们将常用的平台及版本判断可以封装起来。这比使用 #available 判断要简洁一些。
                Text("Hello 6").when(.iOS15) {
                    $0.badge("iOS15")
                }
            }
        }
    }

    // 可以将常用的 #available 判断写到公共函数（或计算属性）中，这样方便在 View 上扩展的 when(...) 中使用
    // 或者甚至将这些函数（或计算属性）都写到 Bool 的扩展上去
    func iOS14() -> Bool {
        guard #available(iOS 14, *) else { return false }
        return true
    }
}

struct ConditionalViewModifierDemos_Previews: PreviewProvider {
    static var previews: some View {
        ConditionalViewModifierDemo1()
            .previewDisplayName("demo1")
    }
}
