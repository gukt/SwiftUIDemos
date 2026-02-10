//
//  SwiftLeeConditionalModifierDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/9/17.
//

import SwiftUI

// MARK: - SwiftLee's Conditional View Modifier Demo

// https://www.avanderlee.com/swiftui/conditional-view-modifier/

extension View {
    /// 如果指定的条件成立，则应用指定的 transform 对当前 View 进行转换。
    /// - Parameters:
    ///     - condition: 需要计算的条件。
    ///     - transform: 应用到当前 View 的转换器。
    /// - Returns: 要么原始的 View，要么是被 transform 装换过的 view（如果条件成立）
    @ViewBuilder func `if`<Content: View>(_ condition: @autoclosure () -> Bool, transform: (Self) -> Content) -> some View {
        if condition() {
            transform(self)
        } else {
            self
        }
    }
}

struct SwiftLeeConditionalViewModifierDemo1: View {
    var body: some View {
        if #available(iOS 14.0, *) {
            Text("Hello, world!")
                .padding()
        } else {
            /// iOS 13 only
            Text("Hello, world!")
                .background(.red) // Apply a red color
                .padding()
        }
    }
}

struct SwiftLeeConditionalViewModifierDemo2: View {
    var shouldApplyBackground: Bool {
        guard #available(iOS 14.0, *) else { return true }
        return false
    }

    var body: some View {
        Text("Hello, World")
            .padding()
            .if(shouldApplyBackground) { view in
                view.background(.red)
            }
    }
}

struct SwiftLeeConditionalViewModifierDemo3: View {
    let shouldApplyBackground = {
        guard #available(iOS 14.0, *) else { return true }
        return false
    }

    var body: some View {
        Text("Hello, World")
            .padding()
            .if({
                guard #available(iOS 14.0, *) else {
                    return true
                }
                return false
            }()) { view in
                view.background(.red)
            }

        // 或者
        Text("Hello, World")
            .padding()
            .if(shouldApplyBackground()) { view in
                view.background(.red)
            }
    }
}

// MARK: - SwiftLeeConditionalViewModifierDemo4

extension Bool {
    static var iOS13: Bool {
        guard #available(iOS 14.0, *) else { return true }
        return false
    }
}

struct SwiftLeeConditionalViewModifierDemo4: View {
    var body: some View {
        Text("Hello, World")
            .padding()
            .if(.iOS13) { view in
                view.background(.red)
            }
    }
}

// MARK: - Previews

struct SwiftLeeConditionalModifierDemos_Previews: PreviewProvider {
    static var previews: some View {
        SwiftLeeConditionalViewModifierDemo1().previewDisplayName("SwiftLee-Demo1")
        SwiftLeeConditionalViewModifierDemo2().previewDisplayName("SwiftLee-Demo2")
        SwiftLeeConditionalViewModifierDemo3().previewDisplayName("SwiftLee-Demo3")
    }
}
