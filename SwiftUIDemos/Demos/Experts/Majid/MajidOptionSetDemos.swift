//
//  MajidOptionSetDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/7/1.
//

import Foundation

/// 枚举是 Swift 语言最强大的特性之一。
/// 它与 Struct 都是值类型。
/// Enum 是在 Swift 中描述独占状态的最佳方式，但是在需要包含状态时该怎么办呢。
/// 假设我们有一些 HistoryFetcher 类，它可以从缓存中获取数据，或者发出网络请求，或者两者兼而有之。
/// 让我们从描述非常简单的源枚举开始。

// enum FetchSource {
//    case memory
//    case disk
//    case remote
//    case cache
//    case all
// }

struct FetchSource: OptionSet {
    let rawValue: Int

    static let memory = FetchSource(rawValue: 1 << 0)
    static let disk = FetchSource(rawValue: 1 << 1)
    static let remote = FetchSource(rawValue: 1 << 2)

    static let cache: FetchSource = [.memory, .disk]
    static let all: FetchSource = [.cache, .remote]
}
