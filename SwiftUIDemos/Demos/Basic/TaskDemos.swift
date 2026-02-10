//
//  TaskDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/6.
//

import SwiftUI

/// DispatchQueue.main.async 和 Task 以及 .task 的基本用法。
///
/// DispatchQueue 是一个对象，它用来管理一组任务在应用程序的主线程或后台线程中串行或并行执行。
struct TaskDemo1: View {
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    TaskDemo1()
}
