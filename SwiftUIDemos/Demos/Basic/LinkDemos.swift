//
//  LinkDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/1.
//

import SwiftUI

// MARK: - LinkDemo1

/// 用 Link 实现各种常规场景要求
/// - 打开网页
/// - 发送邮件
/// - 拨打电话
///
/// TODO:
/// - 要如何让拨打电话生效？
/// - 要如何让发送邮件生效？
///
/// NOTE：请在模拟器里访问，预览窗口无效。
struct LinkDemo1: View {
    var body: some View {
        VStack(spacing: 20) {
            Link("打开网页", destination: URL(string: "https://www.github.com")!)
            Link("拨打电话", destination: URL(string: "tel://1234567890")!)
            Link("发送邮件", destination: URL(string: "mailto:gukaitong@gmail.com")!)
        }
    }
}

// MARK: - LinkDemo2

/// - https://www.cnblogs.com/zuidap/p/15162535.html
struct LinkDemo2: View {
    private var targetUrl = URL(string: "https:/www.github.com")!

    var body: some View {
        VStack {
            // 有多种方式可以实例化一个 Link，请查看 Link 结构所有的 init 方法
            Link(destination: targetUrl, label: { Text("Github") })
            // 尾随闭包的形式：
            Link(destination: targetUrl) { Text("github") }
            // 从 Link 的定义可以看出，label 参数是一个闭包函数，返回的是一个 View，
            // 所以 label 返回值可以是任何 View，并非只能是 Text（但通常都是 Text）
            // 以下返回一个类似 Flutter 中的 ListTile 的 View
            Link(destination: targetUrl, label: {
                HStack(spacing: 16.0) {
                    Image(systemName: "gear")
                        .resizable()
                        .frame(width: 44.0, height: 44.0)
                    VStack(alignment: .leading, spacing: 6.0) {
                        Text("Settings").font(.title)
                        Text("All settings for app").font(.subheadline).foregroundColor(.gray)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .imageScale(.large)
                        .foregroundColor(.gray)
                }.padding()
            })
            // Link 还扩展了一些 init，当 label 是 Text 时，
            // 可以用以下扩展的构造方法构造 Link 实例
            Link("Github", destination: targetUrl)
            // 或者：
            Link(LocalizedStringKey("github"), destination: targetUrl)

            // 得益于 Text 可以识别 Markdown 语法，
            // 所以直接在 Text 中写地址、电话、邮箱等都可以自动被识别 👏👏👏
            Text("你可以通过 [我的 github](https://www.github.com/gukt) 、[13900000000](tel://13900000000) 或 29283212@qq.com 联系我。")

            Link(destination: targetUrl) {
                Text("Github")
            }
            .buttonStyle(.bordered)
        }
    }
}

// MARK: - Previews

#Preview { LinkDemo1() }
#Preview { LinkDemo2() }
