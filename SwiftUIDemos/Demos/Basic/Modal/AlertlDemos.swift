//
//  ModalDemosContentView.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/11.
//

import SwiftUI

// MARK: - AlertDemo1

/// 直接使用 Alert 构造视图（Deprecated），官网文档建议使用 alert 修改器。
struct AlertDemo1: View {
    var body: some View {
        Text("AlertDemo1")
            .alert(isPresented: .constant(true)) {
                // Alert 有标题和 message 描述，标题是粗体显示的，必填的。
                //                Alert(title: Text("网络似乎中断了"))

                // 标题下面可以带上一段 message 描述，可选的。
                // title 和 message 都是 Text 类型
                //                Alert(title: Text("注意"), message: Text("网络似乎有点问题"))

                // 可以只提供一个 dismissButton，
                // 还可以同时提供一个 primaryButton 和 secondaryButton（见下面的例子）
                //                Alert(title: Text("网络似乎中断了"), dismissButton: .default(Text("知道了")))

                // 同时提供 primaryButton 和 secondaryButton
                //                Alert(title: Text("网络似乎中断了"),
                //                      message: Text("请检查网络连接"),
                //                      primaryButton: .default(Text("重新连接"), action: {
                //                          print("重新连接")
                //                      }),
                //                      secondaryButton: .cancel(Text("取消"), action: {
                //                          print("取消")
                //                      }))

                // 以上几个例子中使用了 Alert.Button 的几个实例：.default, .cancel,
                // 此处看看 .destructive 按钮是什么效果
                Alert(title: Text("确定要删除账户吗？"),
                      dismissButton: .destructive(Text("删除"), action: {}))
            }
    }
}

// MARK: - AlertDemo2

struct AlertDemo2: View {
    @State private var isShowingAlert = true

    var button: some View {
        Button("xxx") {
            isShowingAlert.toggle()
        }
    }

    var body: some View {
        VStack {
            button
                // 这种提通过 content 的方式提供 Alert 实例的方式已经被废弃了。
                // Swift 提供了很多新的 alert 修改器，见下面的例子。
                //                .alert(isPresented: $isShowingAlert) {
                //                    Alert(title: Text("确定要删除账户吗？"),
                //                          message: Text("删除后将无法恢复"),
                //                          primaryButton: .destructive(Text("删除"), action: {}),
                //                          secondaryButton: .cancel(Text("取消"), action: {}))
                //                }
                .alert("Hello", isPresented: $isShowingAlert) {
                    Button("OK") {}
                }
        }
    }
}

// MARK: - Previews

#Preview("AlertDemo1") { AlertDemo1() }
#Preview("AlertDemo2") { AlertDemo2() }
