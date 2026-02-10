//
//  CombileDemosContentView.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/9.
//

import Combine
import SwiftUI

// MARK: - CombineDemo1

struct CombineDemo1: View {
    @State private var count = 0
    @StateObject private var viewModel = ContentViewModel()

    class ContentViewModel: ObservableObject {
        @Published private var count = 0
        // 创建一个 Publisher 用于将更新的 count 发布给视图
        var countPublisher: Published<Int>.Publisher { $count }

        private var cancellables = Set<AnyCancellable>()

        func increment() {
            count += 1
        }

        init() {
            // 模拟一个异步操作，每秒自增 count 的值
            Timer.publish(every: 1, on: .main, in: .common)
                .autoconnect()
                .sink { [weak self] _ in
                    self?.increment()
                }
                .store(in: &cancellables)
        }
    }

    var body: some View {
        VStack {
            Text("Count: \(count)")
                .font(.headline)
                .padding()

            Button("Increment") {
                viewModel.increment()
            }
        }
        // 订阅一个发布者（Publisher），
        // 并提供一个 action 闭包，用于处理发布者发出的事件（Events)
        .onReceive(viewModel.countPublisher) { newCount in
            count = newCount
        }
    }
}

// MARK: - CombineDemo2

/// 这是对 CombineDemoView1 的另外一个版本的改写
///
/// 直接从 ObservableObject 中读取状态变量，去掉上一个版本中 View 中使用 State 保存的 count 变量
/// 而是直接从 ContentViewModel 中去读取，
struct CombineDemo2: View {
//    @State private var count = 0
    @StateObject private var viewModel = ContentViewModel()

    class ContentViewModel: ObservableObject {
        @Published var count = 0
        // 创建一个 Publisher 用于将更新的 count 发布给视图
        var countPublisher: Published<Int>.Publisher { $count }

        private var cancellables = Set<AnyCancellable>()

        func increment() {
            count += 1
        }

        init() {
            // 模拟一个异步操作，每秒自增 count 的值
            Timer.publish(every: 1, on: .main, in: .common)
                .autoconnect()
                .sink { [weak self] _ in
                    self?.increment()
                }
                .store(in: &cancellables)
        }
    }

    var body: some View {
        VStack {
            Text("Count: \(viewModel.count)")
                .font(.headline)
                .padding()

            Button("Increment") {
                viewModel.increment()
            }

            Button("Reset") {
                viewModel.count = 0
            }
        }
        // 订阅一个发布者（Publisher），
        // 并提供一个 action 闭包，用于处理发布者发出的事件（Events)
//        .onReceive(viewModel.countPublisher) { newCount in
//            count = newCount
//        }
    }
}

// MARK: - Previews

struct CombileDemosContentView_Previews: PreviewProvider {
    static var previews: some View {
        CombineDemo1().previewDisplayName("demo1")
        CombineDemo2().previewDisplayName("demo2")
    }
}
