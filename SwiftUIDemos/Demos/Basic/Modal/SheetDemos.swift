//
//  SheetDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/1.
//

import SwiftUI

// MARK: Sheet Notes

// sheet 在 iOS 上表现是底部弹出的，覆盖在界面上的，顶部有一点空隙的一个弹出层。
// sheet 在 iPad 上表现为显示在屏幕中间的弹出层。（可在 Preview 底部选择设备预览）
//
// 与 sheet 相对应的 fullScreenCover 就是顶部没有空隙的弹出层（全屏覆盖）。

// MARK: - SheetDemo1

/// 最简单的弹出 Sheet 的方式
struct SheetDemo1: View {
    @State private var isShowingSheet = true

    var body: some View {
        Button("Open a sheet") {
            isShowingSheet.toggle()
        }
        .sheet(isPresented: $isShowingSheet) {
            Text("The Sheet Content")
        }
    }
}

// MARK: - SheetDemo2

/// Sheet 中显示 Toolbar
struct SheetDemo2: View {
    @State private var isShowingSheet = true

    var body: some View {
        Button("Open a sheet") {
            isShowingSheet.toggle()
        }
        .sheet(isPresented: $isShowingSheet) {
            // 因为如果要显示 toolbar，必须放在 NavigationView 中
            NavigationView {
                Text("The Sheet Content")
                    // toolbar 必须显示在 NavigationView 中
                    // 这里只是简单的提供几个 View，在 iOS 上默认被放置在 toolbar 的 trailing 位置
                    // 如果你要指定 placement，请将每个 View 包装在 TabbarItem 中
                    .toolbar {
                        EditButton()
                        Button("Done") {}
                        Text("Hello")
                    }
            }
        }
    }
}

// MARK: - SheetDemo3

// 带关闭和保存按钮的 Sheet
// 关闭之前先提示是否需要保存，如果点保存则直接保存；如果点 cancel 则放弃保存。
struct SheetDemo3: View {
    @State private var isShowingSheet = true
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Button("Open a sheet") {
            isShowingSheet.toggle()
        }
        .sheet(isPresented: $isShowingSheet, content: {
            NavigationView {
                Text("The Sheet Content")
                    .toolbar {
                        ToolbarItem(placement: .primaryAction) {
                            Button("Save") {
                                print("Saving")
                                isShowingSheet.toggle()
                            }
                        }
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Cancel") {
                                print("Cancelling")
                                // 使用 Binding 的变量来关闭 sheet
                                isShowingSheet.toggle()

                                // 实际上，还可以通过 Environment \dismiss 来关闭 Sheet，
                                // 当本例中不生效，这是为什么呢？请仔细思考，下一个 demo 中有演示。
                                //                                dismiss()
                            }
                        }
                    }
            }
        })
    }
}

// MARK: - SheetDemo4

/// 演示使用 dismiss 关闭 sheet
///
/// 回答上一个 SheetDemo3 中提到的使用 dismiss 不生效的问题：
/// 因为： @Environment(\.dismiss) private var dismiss 用错了，它应该放在 Sheet 中显示的 View 内
/// 而上一个 demo 中，放到了触发 Sheet 的那个页面了。
struct SheetDemo4: View {
    @State private var isShowingSheet = true

    func didDismiss() {
        print("Sheet dismissed.")
    }

    struct SheetDemo4Content: View {
        @Binding var isShowing: Bool
        @Environment(\.dismiss) private var dismiss

        var body: some View {
            VStack(spacing: 20) {
                Text("The Sheet Content")

                // 还可以通过从环境变量中取 \dismiss 来关闭 sheet
                // 使用 dismiss 的好处是，不需要传递 Binding<Bool> 值
                Button("关闭（使用 dismiss）") {
                    dismiss()
                }

                // 如果显示在 Sheet 中的 View 已经有了 Binding<Bool> 值，则通过 toggle 这个值就可以实现关闭的目的
                Button("关闭（使用 Binding 值）") {
                    isShowing.toggle()
                }
            }
        }
    }

    var body: some View {
        Button("Open a sheet") {
            isShowingSheet.toggle()
        }
        .sheet(isPresented: $isShowingSheet, onDismiss: didDismiss) {
            SheetDemo4Content(isShowing: $isShowingSheet)
        }
    }
}

// MARK: SheetDemo5 - 阻止非程序性的系统默认关闭行为

struct SheetDemo5Content: View {
    // 使用该状态模拟是否需要保存，通过它来设置是否要阻止 Sheet 等 Presentation 的默认非程序性的关闭行为，
    // 比如，对于 Sheet，用户可以下拉拖动以关闭 Sheet；对于显示在 Pad 或 Mac 上的 Popover，用户可以点击 Popover 内容以外的区域来关闭 Popover。
    // 本例提供了一个按钮来切换该状态，以便演示这个特性。
    @State private var needSave = true
    @State private var isShowingConfimrationDialog = false
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            VStack {
                Text("The Sheet Content")
                Button("Need save? " + "\(needSave)") {
                    needSave.toggle()
                }
            }
            .toolbar {
                ToolbarItem {
                    Button("Save") {
                        print("Saving the data")
                        // 保存成功后，可以直接程序性关闭，而不用设置 needSave 的状态为 false
                        // 这是因为 interactiveDismissDisabled 只影响非程序性关闭的默认行为（比如，对于 iOS 手势下滑关闭）
                        // 而我们使用 dismiss() （或者通过上层传过来的 Binding<Bool> 状态变量来关闭）是**不用多次一举再设置** needSave = false
                        //                        needSave = false
                        dismiss()
                    }
                    .confirmationDialog("内容未保存", isPresented: $isShowingConfimrationDialog) {
                        // 放弃更改是一种破坏性行为（放弃当前数据），所以指定 role 为 destructive，
                        // 这样 Button 会在视觉上重点显示（红色），以提示用户注意该操作具有破坏性。
                        Button("放弃更改", role: .destructive) {
                            dismiss()
                        }
                        // 如果你的 Cancel 按钮没有特定的逻辑，可以不用提供，系统默认会提供一个 Cancel Action
                        //                        Button("Cancel", role: .cancel) {
                        //                            // Cancel
                        //                        }
                        // 比如，你想把默认的 Cancel 按钮的文本设置为 “继续编辑”。
                        Button("继续编辑", role: .cancel) {
                            print("Continue editing")
                        }
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        print("Cancelling")
                        // 如果需要保存，则弹出确认框，提示用户是否要保存；反之关闭 Sheet
                        if needSave {
                            isShowingConfimrationDialog = true
                        } else {
                            dismiss()
                        }
                    }
                }
            }
        }
        // 通过修改 interactiveDismissDisabled 的值来控制是否阻止默认的关闭行为
        .interactiveDismissDisabled(needSave)
    }
}

/// 一个很常见的使用场景：关闭 Sheet 前先检查是否要保存，如果是：弹出确认框让用户选择，让用户选择是要保存还是放弃更改？
struct SheetDemo5: View {
    @State private var isShowingSheet = true

    var body: some View {
        Button("Open a sheet") {
            isShowingSheet.toggle()
        }
        .sheet(isPresented: $isShowingSheet) {
            SheetDemo5Content()
            // 请注意：官方文档讲的很清楚，该修改器要放到 Sheet 展示的视图层级中。
            // 本例放到 SheetDemo5Content 视图的上层，也可以写到 SheetDemo5Content 中
            // 如果将此 modifier 放错了位置，比如在 sheet 修饰符后面写，就不会生效。
            //                .interactiveDismissDisabled(true)
        }
    }
}

// MARK: - Previews

#Preview("SheetDemo1") { SheetDemo1() }
#Preview("SheetDemo2") { SheetDemo2() }
#Preview("SheetDemo3") { SheetDemo3() }
#Preview("SheetDemo4") { SheetDemo4() }
#Preview("SheetDemo5") { SheetDemo5() }
