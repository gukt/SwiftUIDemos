//
//  TextFieldDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/21.
//

import SwiftUI

// MARK: - TextFieldDemo1

/// TextField 的 onCommit 的基本用法。
///
/// TextField 的 onCommit 用来指定当用户提交了某个动作时指定的逻辑。
///
/// 失去焦点并不会触发 onCommit，只有当该 TextField 当前正获得焦点，并输入回车（或按下数字键盘回车）才会触发。如果用户通过快捷键（比如 Tab）切换到其他 TextField，则不会触发 onCommit。
///
/// 触发 onCommit 的同时，TextField 也将失去焦点。
///
/// NOTE：
/// - 无法通过程序控制触发 onCommit。
/// - TextField(_:text:onCommit) 构造器在 iOS 17 以后已经被废弃了。
///
/// 关于如何获取焦点，请查看 ``FocusDemo1``、``FocusDemo2``、``FocusDemo3``、``FocusDemo4``、``FocusDemo5``、``FocusDemo6`` 以及其他。
struct TextFieldDemo1: View {
    @State private var name = ""
    @State private var password = ""

    var body: some View {
        let _ = Self._printChanges()

        Form {
            TextField("Name", text: $name, onCommit: {
                print("onCommit")
            })
            TextField("Password", text: $password)
        }
    }
}

// MARK: - TextFieldDemo2

/// TextField 的 onSubmit 的基本用法、作用域，以及如何阻断作用域。
///
/// onSubmit 和 onCommit 类似，当按下回车（或数字键盘回车）时会触发，同时当前焦点 View 会失去焦点。
///
/// onSubmit 是一个视图修改器，是 Swift3.0 引入的。和 onEditingChange、onCommit 不同的是，后者是定义在 TextField 自身上的（通过 TextField 构造器）,而 onSubmit 是一个 modifier，可以在视图层级结构的更上层定义，并可以同时管理多个 TextField（通过 onSubmit 的第一个参数 triggers 来指定哪些 View 的变化可以触发 onSubmit 指定的 action)。
///
/// 如果没有指定 onSubmit 的第一个参数 triggers，则使用默认值 .text，表示所有的文本输入框中接收到回车都会触发。
///
/// SubmitTriggers 是一个 OptionSet 类型，当前有两个：.text 和 .search，你可以组合它们两个：[.text, .search]
///
/// onSubmit 和 onCommit 一样，也适用于 SecureField。
struct TextFieldDemo2: View {
    @State private var name = ""
    @State private var password = ""

    var body: some View {
        let _ = Self._printChanges()
        Group {
            Form {
                TextField("Name", text: $name)
                TextField("Password", text: $password)
            }
            // 由于 onSubmit 是定义在两个 TextField 层级结构之上的，所以无论 name 还是 password 输入框中输入了回车，这里的 onSubmit 定义的 action 都会被执行。
            // 本例中，在Name 和 Password 中回车，都会触发这里的 onSubmit。
            .onSubmit {
                print("onSubmit 1")
            }
            // 如果在多个层级结构上都有 onSubmit，则最外层的先执行。
            .onSubmit {
                print("onSubmit 2")
            }
        }
        // 这个最外层的先执行，所以 Name 或 Password 中回车后，我们将看到的事 3 - 2 - 1 依次执行
        // 可以通过 submitScope 来阻断作用域，这样 submitScope 修饰视图的上层视图就不会执行了。
        // 我们在这里添加了 submitScope()，onSubmit 3 就不会执行了，反之，onSubmit 作用域会一直往上都有效。
        .submitScope()
        .onSubmit {
            print("onSubmit 3")
        }
    }
}

// MARK: - TextFieldDemo3

/// onSubmit 对 Search 的支持，以及什么什么时候会阻断？如何避免阻断？
///
/// iOS 15 新增了在搜索框中按下回车（或数字键盘上的 Search 按钮）也会触发 onSubmit 的功能。
/// onSubmit(of: .search) 也会在视图层级树上往上传递的（执行顺序是从上到下）
/// 本例我们可以看到执行顺序是： #5 > 4 > 3 > 2 > 1。
/// 在 #2 onSubmit 的后面，我们如果添加了 onSubmit(of: .text) 就会阻断这种传递，我们可以取消 #2 onSubmit 后的那段被注释了的代码，我们将会看 #2 > #1, #5 $4 $3 被阻断了
///
/// 参考：https://zhuanlan.zhihu.com/p/423878795
struct TextFieldDemo3: View {
    @State private var name = ""
    @State private var password = ""
    @State private var searchText = ""

    var body: some View {
        let _ = Self._printChanges()
        NavigationStack {
            Group {
                Form {
                    TextField("Name", text: $name)
                    TextField("Password", text: $password)
                }
                .searchable(text: $searchText)
                .onSubmit(of: .search) {
                    print("#1 onSubmit: of search")
                }
                .onSubmit(of: .search) {
                    print("#2 onSubmit: of search")
                }
                // 如果我们开启这里，将会看到顶层视图上定义的 .onSubmit(of: .search) 被阻断了，因为这里默认的 triggers（OptionSet） 是 .text，不包含 .search，如果包含就可以不被阻断。
                //                .onSubmit {
                //                    print("onSubmit 1")
                //                }
                // 这里指定的 of triggers 里包含了 .search，所以并不会阻断上层 onSubmit 的作用域。
                .onSubmit(of: [.text, .search]) {
                    print("onSubmit: [.text, .search]")
                }
                .onSubmit(of: .search) {
                    print("#3 onSubmit: of search")
                }
            }
            .onSubmit(of: .search) {
                print("#4 onSubmit: of search")
            }
        }
        .onSubmit(of: .search) {
            print("#5 onSubmit: of search")
        }
    }
}

// MARK: - Previews

#Preview { TextFieldDemo1() }
#Preview { TextFieldDemo2() }
#Preview { TextFieldDemo3() }
