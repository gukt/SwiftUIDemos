//
//  ToastDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/26.
//

import SwiftUI

/// https://www.fivestars.blog/articles/swiftui-hud/
///
/// 但是这个实现会被 Sheet 和 FullScreenCover 覆盖，作者在这篇文章中提出了解决方案：https://www.fivestars.blog/articles/swiftui-windows/
class ToastState<T: View>: ObservableObject {
    @Published var isPresented = false
    var title: String = ""
    var systemImage: String = ""
    var content: T?

    func show(title: String, systemImage: String) {
        self.title = title
        self.systemImage = systemImage
        withAnimation {
            self.isPresented = true
        }
    }

    func show<Content: View>(@ViewBuilder content: () -> Content) {
        self.content = content() as? T
        withAnimation {
            self.isPresented = true
        }
    }
}

extension View {
    func toast<Content: View>(isPresented: Binding<Bool>, @ViewBuilder content: () -> Content) -> some View {
        self.overlay(alignment: .bottom) {
            if isPresented.wrappedValue {
                content()
                    .imageScale(.medium)
                    .font(.headline)
                    .padding(.horizontal, 15)
                    .padding(.vertical, 20)
                    .background(Color.gray, in: .rect(cornerRadius: 12))
                    .alignmentGuide(.bottom, computeValue: { _ in 100 })
                    // 指定动画过渡效果
                    .transition(AnyTransition.move(edge: .bottom).combined(with: .opacity))
                    // 延迟异步执行关闭，从出现时就立即开始计时。
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                            withAnimation {
                                isPresented.wrappedValue = false
                            }
                        }
                    }
            }
        }
    }
}

struct ToastDemo2: View {
    var body: some View {
        VStack {
            Text("Page Content")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .overlay(alignment: .bottom) {
            HStack(spacing: 12) {
                Image(systemName: "wifi")
                    .imageScale(.large)
                Text("网络似乎有点问题")
            }
            .font(.headline)
            .padding(.horizontal, 15)
            .padding(.vertical, 20)
            .background(Color.gray, in: .rect(cornerRadius: 12))
            .alignmentGuide(.bottom, computeValue: { _ in 100 })
//            .zIndex(1) // ???: 别人在 ZStack 中用的，我在 overlay 中是否还需要？https://www.fivestars.blog/articles/swiftui-hud/
        }
    }
}

struct ToastDemo3: View {
    @State private var showToast = false
    var body: some View {
        VStack {
            Button("Show toast") {
                withAnimation(.spring(duration: 0.5)) {
                    self.showToast.toggle()
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .overlay(alignment: .bottom) {
            if self.showToast {
                HStack(spacing: 12) {
                    Image(systemName: "wifi")
                    Text("网络似乎有点问题")
                }
//                Label("网络似乎有点问题", systemImage: "wifi")
                .imageScale(.medium)
                .font(.headline)
                .padding(.horizontal, 15)
                .padding(.vertical, 20)
                .background(Color.gray, in: .rect(cornerRadius: 12))
                .alignmentGuide(.bottom, computeValue: { _ in 100 })
                // 添加过渡效果
                .transition(AnyTransition.move(edge: .bottom).combined(with: .opacity))
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                        withAnimation {
                            self.showToast = false
                        }
                    }
                }
                .zIndex(1)
            }
        }
    }
}

struct ToastDemo4: View {
    @State private var showToast = false
    var body: some View {
        VStack {
            Button("Show toast") {
                withAnimation(.spring(duration: 0.5)) {
                    self.showToast.toggle()
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .toast(isPresented: self.$showToast) {
            HStack(spacing: 12) {
                Image(systemName: "wifi")
                Text("网络似乎有点问题，请检查。")
            }
        }
    }
}

// struct ToastDemo5: View {
//    @StateObject private var toastState = ToastState()
//    var body: some View {
//        VStack {
//            Button("Show toast") {
//                self.toastState.title = "已喜爱"
//                self.toastState.systemImage = "heart.fill"
//
//                withAnimation(.spring(duration: 0.5)) {
//                    self.toastState.isPresented.toggle()
//                }
//            }
//        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .toast(isPresented: self.$toastState.isPresented) {
//            Label(self.toastState.title, systemImage: self.toastState.systemImage)
//        }
//    }
// }

// struct ToastDemo6: View {
//    @StateObject private var toastState = ToastState()
//    var body: some View {
//        VStack {
//            Button("Show toast") {
//                // !!!: 我希望是全局提供一个 ToastAction，通过环境变量的方式全局显示 toast
//                // @Environment(\.toast) var toast
//                // toast("已喜爱", systemImage: "heart.fill")
//                // 但这种需要在全局 contentView 上加上一个 toast modifier，不然 toast 没地方显示。
//                // 似乎有很多种方式实现，子 view 也可以通过 PreferenceKey 的方式实现吧，父 View 只要监听到就显示 toast。
//                // 另外，提供多种形式的 Toast，Label 就不需要了。
//                // SpinnerToast, 用来显示进度条，默认居中显示。可以只带图标也可以带文字。
//                // AlertToast, 用来显示警告提醒信息。
//                // BannerToast, 用来显示横幅信息。
//                // HudToast, 用来显示 HUD 信息。
//                self.toastState.show(
//                    title: "已取消喜爱",
//                    systemImage:
//                    "heart.slash")
//            }
//        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .toast(isPresented: self.$toastState.isPresented) {
//            Label(self.toastState.title, systemImage: self.toastState.systemImage)
//        }
//    }
// }

// TODO: 提供一个 @Environment(\.toast) 它是一个 action，用以调用 toastState 的 show 方法

// #Preview { ToastDemo1() }
#Preview { ToastDemo2() }
#Preview { ToastDemo3() }
#Preview { ToastDemo4() }
// #Preview { ToastDemo5() }
