//
//  FocusDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/21.
//

import SwiftUI

/// References:
/// - https://peterfriese.dev/posts/swiftui-list-focus/
/// - https://zhuanlan.zhihu.com/p/423878795

// MARK: - FocusDemo1

/// 利用 TextField 的 onEditingChanged 构造器参数检测 TextField 的焦点状态。
///
/// 当 TextField 获得焦点时 onEditingChanged 就会立即触发，此时 value 为 true；当 TextField 失去焦点时，onEditingChanged 也会触发，此时 value 为 false。
///
/// 从字面意义上理解就是：onEditingChanged 表示该 TextField 的编辑状态是否发生了变更，当一个 TextField 获得了焦点，但还没有做任何编辑，也视为它的编辑状态发生变化了。
///
/// 这个 onEditingChanged 很有歧义，特别是对于有其他程序开发经验的朋友，他们可能会认为这个回调函数是用来指示值发生了变更的，但实际上并不是，它只是只是输入状态（焦点）是否发生了变更。
///
/// 另外，从 Self._printChanges() 的输出可以看出：
/// - 当获得焦点时 onEditingChanged 触发，但并没有伴随 body 属性的重新计算。
/// - 当 TextField 每次输入的变更都会导致 body 的重新计算。这也是显而易见的，因为要 TextField 中显示的可输入的内容发生了变化了嘛。
struct FocusDemo1: View {
    @State private var name = ""
    @State private var password = ""

    var body: some View {
        let _ = Self._printChanges()

        VStack {
            TextField("Name", text: $name, onEditingChanged: { value in
                print("onEditingChanged: \(value)")
            })
            TextField("Password", text: $password)
        }.padding()
    }
}

// MARK: - FocusDemo2

/// FocusState 的基本用法 - 使用 focused(_ condition:) 绑定一个 Bool 值。
///
/// 肘子的 Swift 笔记：https://zhuanlan.zhihu.com/p/423878795
///
/// 在 iOS 15（Moterey）之前，SwiftUI 没有为 TextField 提供获得焦点的方法（例如：becomeFirstResponder），因此在相当长的时间里，开发者只能通过非 SwiftUI 的方式来实现类似的功能。在 SwiftUI 3.0 中，苹果为开发者提供了一个远好于预期的解决方案，同 onSubmit 类似，可以从更高的视图层次来统一对视图中的 TextField 进行焦点的判断和管理。
///
/// 使用 focused 视图修饰符，可以指定一个 @FocusState 装饰的属性，一旦内部的 TextField 焦点发生变化，都会改变这个绑定值。
struct FocusDemo2: View {
    @State private var name = ""
    @State private var password = ""
    @FocusState private var isNameFocused: Bool

    var body: some View {
        Form {
            // TODO: -有些逻辑还需要继续完善
            // FIXME: Fix it ASAP.
            // !!!: 这里写的太好了
            // ???: 这里有点疑问
            // MARK: 需要记录日志
            TextField("Name", text: $name)
                .focused($isNameFocused)
                .onChange(of: isNameFocused) {
                    print("isNameFocused: \($0)")
                }
            TextField("Password", text: $password)
            // !!!: 点击按钮并不会让 TextField 失去焦点，这和 Web 是不一样的。
            Button("Submit") {
                print("Submit")
            }
        }
    }
}

// MARK: - FocusDemo3

/// FocusState 的基本用法 - 使用 focused(_ equals:) 绑定一个枚举值。
///
/// 如果表单中需要管理焦点的 View 不多，我们当然可以使用上面 demo 中使用 FocusState 绑定多个 Bool 类型的值，但是如果需要管理很多 View 焦点时，上面的方式就显的麻烦了，Swift 还为我们提供了一个 focused(_ equals:) 修改器，它可以绑定任何 hash 类型。
///
/// 本例中我们自定义了一个 enum 类型 FocusedField，它需要符合 Hashable 协议，因为 @FocusState 需要其绑定的值要么是 Bool 型要么是 Hashable 类型。
///
struct FocusDemo3: View {
    @State private var name = ""
    @State private var password = ""
    // 这个 focusedField 变量值随时会根据焦点的变化而被更新，如果它等于 FocusedField.name 就表示 Name 输入框当前获得了焦点，如果它为 nil，则表示当前没有任何元素获得焦点，这种方式就很简单也容易理解。
    // NOTE: 这里一定要定义为 Optional 类型。
    @FocusState private var focusedField: FocusedField?

    private enum FocusedField: Hashable {
        case name
        case password
    }

    var body: some View {
        Form {
            TextField("Name", text: $name)
                .focused($focusedField, equals: .name)
            TextField("Password", text: $password)
                .focused($focusedField, equals: .password)

            Button("Submit") {
                print("Submit Clicked.")
            }
        }
        .onChange(of: focusedField) { value in
            print("focusedField: \(String(describing: value))")
        }
    }
}

// MARK: - FocusDemo4

/// 让页面展现后，指定某个元素获得焦点。
///
/// 可以通过 onAppear 里直接设定 @FocusState 包装变量的值即可。
///
/// 为什么不直接给 @FocusState 包装变量赋值呢？因为不允许，@FocusState 并没有像 @State 那样提供了如：
/// - public init(wrappedValue value: Value)
/// - public init(initialValue value: Value)
/// 这样的初始化器， @FocusState 只有无参初始化器
struct FocusDemo4: View {
    @State private var name = ""
    @State private var password = ""
    @FocusState private var focused: FocusedField?

    private enum FocusedField: Hashable {
        case name, password
    }

    var body: some View {
        Form {
            TextField("Name", text: $name)
                .focused($focused, equals: .name)

            SecureField("Password", text: $password)
                .focused($focused, equals: .password)

            Button("Submit") {
                print("Submit")
            }
        }
        .onAppear {
            focused = .name

            //            // 当然了，也可以设定延时执行
            //            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            //                focused = .name
            //            }
        }
    }
}

// MARK: - FocusDemo5

/// 在多个表单元素之间依次获得焦点，表单验证时自动聚焦到有问题的元素上。
///
/// 本例效果：打开页面后，默认 name 获得焦点，回车后接下来的元素会获得焦点。code 中回车 name 会继续获得焦点。
///
/// 点击 Submit 按钮时，会校验每个表单元素是否合法，如果不合法将显示错误提示并将焦点聚焦到有问题的那个元素上。
///
struct FocusDemo5: View {
    @State private var name = ""
    @State private var password = ""
    @State private var code = ""
    @State private var error: String?
    @FocusState private var focused: FocusedField?

    private enum FocusedField: Hashable {
        case name, password, code
    }

    var body: some View {
        Form {
            TextField("Name", text: $name)
                .focused($focused, equals: .name)
                .onSubmit {
                    focused = .password
                }

            SecureField("Password", text: $password)
                .focused($focused, equals: .password)
                .onSubmit {
                    focused = .code
                }

            TextField("SMS Code", text: $code)
                .focused($focused, equals: .code)
                .onSubmit {
                    focused = .name
                }

            Button("Submit") {
                print("Submit...")

                if name.isEmpty {
                    error = "Name must not be empty."
                    focused = .name
                } else if password.isEmpty {
                    error = "Password must not be empty."
                    focused = .password
                } else if code.isEmpty {
                    error = "Code must not be empty."
                    focused = .code
                } else {
                    error = nil
                }
            }

            if error != nil {
                Text("\(error!)").foregroundStyle(Color.red)
            }
        }
        .onAppear {
            focused = .name // 首次展现后，让 name 获得焦点
        }
        // 前面写的分散到每个 TextField 中，也可以集中在 onSubmit 里处理
//        .onSubmit {
//            switch focused {
//            case .name:
//                focused = .password
//            case .password:
//                focused = .code
//            case .code:
//                focused = .name
//            default: break
//            }
//        }
    }
}

// MARK: - FocusDemo6 (TODO)

/// 让 Searchable 获得焦点（貌似 Stackoverflow 和 Apple Forum 都没有什么直接的解决方案）

struct FocusDemo6: View {
    @State private var searchText = ""

    var body: some View {
        Form {
            Text("Hello")
        }
        .searchable(text: $searchText)
    }
}

// MARK: - FocusDemo7 (TODO)

// 使用快捷键获得焦点: https://zhuanlan.zhihu.com/p/423878795
// 创建自己的 onEditingChange: https://zhuanlan.zhihu.com/p/423878795

// MARK: - Previews

// #Preview { FocusDemo1() }
// #Preview { FocusDemo2() }
// #Preview { FocusDemo3() }
#Preview { FocusDemo4() }
// #Preview { FocusDemo5() }
// #Preview { FocusDemo6() }
