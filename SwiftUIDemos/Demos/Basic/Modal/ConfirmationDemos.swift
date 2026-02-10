//
//  ConfirmationDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/1.
//

import SwiftUI

// MARK: - Notes

// 之前旧的用法中，使用 actionSheet 然后提供 content 内容为 ActionSheet 实例来实现多选项的弹出层，现在该方法已经被废弃了，请减下面的 ``ActionSheetDemo1``, 新版本的 SwfitUI 中建议使用 confirmationDialog 修改器来提供 “多选项”的弹出确认框。

// MARK: - ActionSheetDemo1

/// 官方实例 - https://developer.apple.com/documentation/swiftui/actionsheet
///
/// NOTE：
/// .actionSheet(isPresented:content:) 已经废弃，请使用 confirmationDialog(...) 代替
struct ActionSheetDemo1: View {
    @State private var showActionSheet = false
    var body: some View {
        Button("Tap to show action sheet") {
            showActionSheet = true
        }
        .actionSheet(isPresented: $showActionSheet) {
            ActionSheet(title: Text("Resume Workout Recording"),
                        message: Text("Choose a destination for workout data"),
                        buttons: [
                            .cancel(),
                            .destructive(
                                Text("Overwrite Current Workout"),
                                action: {}
                            ),
                            .default(
                                Text("Append to Current Workout"),
                                action: {}
                            )
                        ])
        }
    }
}

// MARK: - ConfirmationDialogDemo1

// https://developer.apple.com/documentation/swiftui/view/confirmationdialog(_:ispresented:titlevisibility:actions:)-46zbb
struct ConfirmationDialogDemo1: View {
    @State private var isShowingDialog = true
    var title: String = "Empty Trash"

    var body: some View {
        Button("Empty Trash") {
            isShowingDialog = true
        }
        .confirmationDialog(
            title,
            isPresented: $isShowingDialog
        ) {
            // 默认按钮会以更突出的样式显示
            Button("Default Action") {
                // Handle default action.
            }
            Button("Default Action 2") {
                // Handle default action.
            }
            Button("Empty Trash", role: .destructive) {
                // Handle empty trash action.
            }
            Button("Empty Trash 2", role: .destructive) {
                // Handle empty trash action.
            }
            // 如果你不提供 Cancel 按钮，系统也会默认添加一个的。
            // 默认情况下，对话框包括一个标准的关闭（dismiss）操作。
            // 如果您提供具有取消角色的按钮，该按钮将取代默认的关闭操作。 您不必用取消按钮的操作来关闭演示文稿。
            //            Button("Cancel", role: .cancel) {
            //                isShowingDialog = false
            //            }
            //            // Cancel 角色的按钮好像只能显示一个，本例提供了多个，最终只显示最后一个（Cancel 2）
            //            Button("Cancel 2", role: .cancel) {
            //                isShowingDialog = false
            //            }
        } message: {
            Text("You cannot undo this action.")
        }
    }
}

// MARK: - Previews

#Preview("ActionSheetDemo1") { ActionSheetDemo1() }
#Preview("ConfirmationDialogDemo1") { ConfirmationDialogDemo1() }
