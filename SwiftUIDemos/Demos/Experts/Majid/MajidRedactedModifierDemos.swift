//
//  MajidRedactedModifierDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/7/1.
//

import SwiftUI

// MARK: - MajidRedactedModifierDemo1

/// 骨架屏演示。
///
/// Redacted modifier 将对 iOS 应用程序如何处理加载状态产生重大影响。
/// 在 WWDC20 期间，苹果向我们展示了一种简单的方法，使用 Redacted modifier 从主屏幕小部件隐藏数据。
/// redacted 这个单词真不好翻译，字典意思有：断章取义、删除真相等意思。
///
/// https://swiftwithmajid.com/2020/10/22/the-magic-of-redacted-modifier-in-swiftui/
///
/// 关于自定义 Redacted 效果，另请参阅：https://www.fivestars.blog/articles/redacted-custom-effects/
struct MajidRedactedModifierDemo1: View {
    var body: some View {
        Form {
            Section("原始视图") {
                List {
                    ForEach(1..<4) {
                        Label("Item-\($0)", systemImage: "heart").badge("\($0)")
                    }
                }
            }

            // 使用 redacted 修饰符显式一个骨架屏
            Section("使用 redacted 修饰符显式一个骨架屏") {
                List {
                    ForEach(1..<4) {
                        Label("Item-\($0)", systemImage: "heart")
                            .badge("\($0)")
                    }
                }
                // @available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
                .redacted(reason: .placeholder)
            }

            // 允许骨架屏中的部分内容显示出来
            Section("允许骨架屏中的部分内容显示出来") {
                List {
                    ForEach(1..<4) { index in
                        Label {
                            Text("Item-\(index)")
                        } icon: {
                            Image(systemName: "heart")
                                .unredacted() // 👈🏻 让骨架屏中图片显示出来
                        }
                        .badge(index)
                    }
                }
                .redacted(reason: .placeholder)
            }
        }
    }
}

// MARK: - MajidRedactedModifierDemo2

extension RedactionReasons {
    static let text = RedactionReasons(rawValue: 1 << 10)
    static let images = RedactionReasons(rawValue: 1 << 11)
    static let badge = RedactionReasons(rawValue: 1 << 12)
}

extension View {
    // 扩展一个新的实例方法，方便我们根据条件判断以启用/禁用骨架屏
    @ViewBuilder func unredacted(when condition: Bool) -> some View {
        if condition {
            unredacted()
        } else {
            // Use default .placeholder or implement your custom effect
            redacted(reason: .placeholder)
        }
    }
}

// MARK: - MajidRedactedModifierDemo2

/// 正如我们了解到的，redacted 修饰符接受一个 reason 参数。
/// 这是伟大的，我们可以创造许多不同的原因，只隐藏我们需要的部分。
/// SwiftUI 提供了一个名为 redaction 挑战的特殊环境值，
/// 用于获取应用于当前视图层次结构的 redacted reason。
/// 让我们首先看看带有更多选项的扩展 Redaction 挑战结构。
struct MajidRedactedModifierDemo2: View {
    // SwiftUI 提供了一个 redactionReasons，允许我们从当前视图的环境中取得 RedactionReasons
    // 之所以取名用复数形式，应为它遵循 OptionSet 协议，用复数更贴合它所表达的内在含义。
    @Environment(\.redactionReasons) var reasons
    @State var isLoading = false

    var body: some View {
        List {
            Section("允许骨架屏中的部分内容显示出来") {
                ForEach(1..<4) { index in
                    Label {
                        // 这里我们判断，如果 reasons 里包含自定义的 .text，就不隐藏文本
                        if reasons.contains(.text) {
                            Text("Item-\(index)")
                                .unredacted()
                        } else {
                            Text("Item-\(index)")
                        }
                    } icon: {
                        if reasons.contains(.images) {
                            Image(systemName: "heart")
                                .unredacted()
                        } else {
                            Image(systemName: "heart")
                        }
                    }
                    .badge(index)
                }
                // 在未加载完之前显示骨架屏
                .redacted(reason: isLoading ?.placeholder : [])
            }
        }
        .refreshable {
            do {
                isLoading = true
                // 模拟 3 秒延时加载
                try await Task.sleep(nanoseconds: 3_000_000_000)
                isLoading = false
            } catch {
                isLoading = false
            }
        }
    }
}

// MARK: - MajidRedactedModifierDemo3

struct MajidRedactedModifierDemo3: View {
    @Environment(\.redactionReasons) var reasons
    @State var isLoading = false

    var body: some View {
        List {
            Section("允许骨架屏中的部分内容显示出来") {
                ForEach(1..<4) { index in
                    Label {
                        Text("Item-\(index)")
                            // 这是在 View 上扩展的自定义的 unredacted 方法
                            // 如果 reasons 没有 .privacy 就显示出来，否则就是认为是隐私的（需要遮挡住）
                            // 如果该 view 层级结构的环境中如果指定了 reason 包含有 privacy，那么此处就会被遮住
                            // 所以你会看到，不管是否加载，这里的内容都会被遮住
                            .unredacted(when: !reasons.contains(.privacy))
                    } icon: {
                        Image(systemName: "heart")
                            .unredacted(when: reasons.contains(.images))
                    }
                    .badge(index)
                }
                // 由于在 ForEach 上应用了 redacted 且在 isLoading 时 reason 为 placeholder，因此在未加载完之前，所有 List Items 都显示骨架屏
                .redacted(reason: isLoading ?.placeholder : [])
            }
        }
        .refreshable {
            do {
                isLoading = true
                // 模拟 3 秒延时加载
                try await Task.sleep(nanoseconds: 3_000_000_000)
                isLoading = false
            } catch {
                isLoading = false
            }
        }
    }
}

// MARK: - Previews

struct MajidRedactedModifierDemos_Previews: PreviewProvider {
    static var previews: some View {
        MajidRedactedModifierDemo1().previewDisplayName("demo1")

        MajidRedactedModifierDemo2()
            .environment(\.redactionReasons, .text)
            .previewDisplayName("demo2")

        MajidRedactedModifierDemo3()
            .environment(\.redactionReasons, [.images, .privacy])
            .previewDisplayName("demo3")
    }
}
