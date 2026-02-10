//
//  MajidViewModifierDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/30.
//

import SwiftUI

// MARK: - Helps

@MainActor final class Store: ObservableObject {
    struct Product: Identifiable {
        var id = UUID()
    }

    @Published private(set) var products: [Product] = [
        .init(), .init(), .init()
    ]

    func fetchProducts() async {
        do {
            try await Task.sleep(nanoseconds: 3_000_000_000)
            products = [.init(), .init(), .init(), .init(), .init()]
        } catch {
            // Ignore CancellationError
        }
    }

    func search(matching: String) async {
        do {
            try await Task.sleep(nanoseconds: 3_000_000_000)
            products = [.init(), .init()]
        } catch {
            // 为了观察任务取消，我们将每次搜索的内容（matching）以及错误信息打印出来
            print("Error: matching: \(matching), \(error.localizedDescription)")
        }
    }
}

/// 通过 task modifier 执行一个异步的任务时，需要 Debouncing 的场景非常常见，所以有必要包装一下。
/// 要了解有关构建自定义视图修饰符的更多信息，请看我的文章《 SwiftUI 中的视图修饰符》。
/// https://swiftwithmajid.com/2019/08/07/viewmodifiers-in-swiftui/
///
/// 定义一个自定义的 ViewModifier，实际上很简单，就是 demo3 用到的代码片段移到 body 闭包中来即可。
///
/// 唯一需要做的就是为该自定义 ViewModifier 指定一系列常用的参数。
///
/// https://swiftwithmajid.com/2022/06/28/the-power-of-task-view-modifier-in-swiftui/
struct DebouncingTaskViewModifier<ID: Equatable>: ViewModifier {
    let id: ID
    let priority: TaskPriority
    let nanoseconds: UInt64
    let task: @Sendable () async -> Void

    init(
        id: ID,
        priority: TaskPriority = .userInitiated,
        nanoseconds: UInt64 = 0,
        task: @Sendable @escaping () async -> Void
    ) {
        self.id = id
        self.priority = priority
        self.nanoseconds = nanoseconds
        self.task = task
    }

    func body(content: Content) -> some View {
        content.task(id: id, priority: priority) {
            do {
                try await Task.sleep(nanoseconds: nanoseconds)
                await task()
            } catch {
                // Ignore cancellation
            }
        }
    }
}

extension View {
    func task<ID: Equatable>(
        id: ID,
        priority: TaskPriority = .userInitiated,
        nanoseconds: UInt64 = 0,
        task: @Sendable @escaping () async -> Void
    ) -> some View {
        modifier(
            DebouncingTaskViewModifier(
                id: id,
                priority: priority,
                nanoseconds: nanoseconds,
                task: task
            )
        )
    }
}

// MARK: - MajidTaskModifierDemo1

/// SwiftUI 中 task 视图修饰符的强大功能
///
/// https://swiftwithmajid.com/2022/06/28/the-power-of-task-view-modifier-in-swiftui/
struct MajidTaskModifierDemo1: View {
    @StateObject private var store = Store()

    var body: some View {
        NavigationStack {
            // List 中会先看到 3 行，task modifier 中指定的任务指定完成后，list 中 items 个数变为 5 个
            List(store.products) { product in
                NavigationLink {
                    Text(product.id.uuidString)
                } label: {
                    Text(product.id.uuidString)
                }
            }
            // task 视图修改器的作用是：
            // > Adds an asynchronous task to perform before this view appears.
            // 它用来指定在视图出现（appear）之前执行的任务。
            //
            // 它返回一个在该 View 出现之前 “异步执行指定的异步任务” 的视图。
            // > Return Value:
            // > A view that runs the specified action asynchronously before the view appears.
            //
            // 在任务完成之前，视图消失之后的某个时间点，SwiftUI 将会自动地取消这个异步任务。
            //
            // Majid: 任务视图修改器 (Task view modifier) 是通过 SwiftUI 进入 Swift 并发世界的关键。它允许我们利用 "协作取消" 的力量，和 “SwiftUI 视图的生命周期”
            // Majid: 来构建复杂的异步任务。任务视图修饰符启动非结构化异步任务并将其绑定到视图生命周期。只要视图消失，SwiftUI 就会通过传播协作取消来自动取消正在进行的任务。
            // 默认情况下，task 修改器的 priority 是 userInitiated（最高）,但是您也可以使用较低的优先级，如 utility 或 background。
            .task(priority: .background) {
                await store.fetchProducts()
            }
        }
    }
}

// MARK: - MajidTaskModifierDemo2

/// SwiftUI 中 task 视图修饰符的强大功能
///
/// 利用  .task(id:) 指定一个 equatable 的 task id，当两次值发生改变时，SwiftUI 将自动取消之前的任务，并创建新的任务。
///
/// https://swiftwithmajid.com/2022/06/28/the-power-of-task-view-modifier-in-swiftui/
struct MajidTaskModifierDemo2: View {
    @StateObject private var store = Store()
    @State private var query = ""

    var body: some View {
        NavigationStack {
            List(store.products) { product in
                NavigationLink {
                    Text(product.id.uuidString)
                } label: {
                    Text(product.id.uuidString)
                }
            }
            // 在列表的顶部显示一个搜索框，它接受一个状态变量用于保存用户输入的搜索文本
            .searchable(text: $query)
            // 和 task(priority:) 不同的是，该方法接受一个 id 参数，用以区分不同的任务，
            // 如果 id 发生了变化，将会自动取消之前的 task 并重新创建新的 task，
            // 由于要检测指定的值是否发生了变更，所以 id 要遵循 Equatable 协议。
            // 本例中，我们将 "用户输入的搜索关键字” 作为 task id，每次用户改变搜索内容时，前面的任务会被自动取消，新的 task 会被创建
            .task(id: query) {
                await store.search(matching: query)
            }
        }
    }
}

// MARK: - MajidTaskModifierDemo3

/// SwiftUI 中 task 视图修饰符的强大功能
///
/// 利用  .task(id:) 指定一个 equatable 的 task id，当两次值发生改变时，SwiftUI 将自动取消之前的任务，并创建新的任务。
///
/// 考虑到不要对服务器进行频繁的请求，然后这些请求可能又是被很快取消的，所以本例实现了 debounce 的效果
///
/// https://swiftwithmajid.com/2022/06/28/the-power-of-task-view-modifier-in-swiftui/
struct MajidTaskModifierDemo3: View {
    @StateObject private var store = Store()
    @State private var query = ""

    var body: some View {
        NavigationStack {
            List(store.products) { product in
                NavigationLink {
                    Text(product.id.uuidString)
                } label: {
                    Text(product.id.uuidString)
                }
            }
            .searchable(text: $query)
            .task(id: query) {
                // 但是这里有个问题，用户的输入变更会非常频繁，我们希望有个 debounce 效果，不要每次任务一被创建就立即请求服务器
                // 这样会造成服务器请求的大量积压，然后这些请求又可能会立即取消。
                // 得益于 SwiftUI 会自动取消之前的任务，我们可以只用加以下行来实现 debounce 效果
                do {
                    // 当 sleep 过程中任务被取消，将会被 catch 捕获，这样就不会向服务器发送请求了
                    try await Task.sleep(nanoseconds: 300_000_000)
                    await store.search(matching: query)
                } catch {
                    // Task cancelled without network request.
                }
            }
        }
    }
}

// MARK: - MajidTaskModifierDemo4

struct MajidTaskModifierDemo4: View {
    @StateObject private var store = Store()
    @State private var query = ""

    var body: some View {
        NavigationStack {
            List(store.products) { product in
                NavigationLink {
                    Text(product.id.uuidString)
                } label: {
                    Text(product.id.uuidString)
                }
            }
            .searchable(text: $query)
            // 这个 task modifier 是自定义的
            .task(id: query, nanoseconds: 300_000_000) {
                await store.search(matching: query)
            }
        }
    }
}

// MARK: - Previews

struct MajidTaskModifierDemos_Previews: PreviewProvider {
    static var previews: some View {
        MajidTaskModifierDemo1().previewDisplayName("task modifier demo1")
        MajidTaskModifierDemo2().previewDisplayName("task modifier demo2")
        MajidTaskModifierDemo3().previewDisplayName("task modifier demo3")
        MajidTaskModifierDemo4().previewDisplayName("task modifier demo4")
    }
}
