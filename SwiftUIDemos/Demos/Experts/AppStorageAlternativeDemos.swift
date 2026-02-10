//
//  AppStorageAlternativeDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/12/4.
//

import Combine
import Foundation
import SwiftUI

/// 如果我们只是简单地使用 @AppStorage 属性包装器来访问 UserDefaults，实际上是够用且比较简单的。但如果我们要在整个应用中的很多页面中都要访问用户首选项，那么 @AppStorage 属性包装器就有一些缺点了：
///
/// - 为所有的 @AppStorage 更改 store 并不那么简单。
/// - 使用字符串字面量来指定键名很容易出错，如果键名发生了变化也很难重构，必须手动更改。
/// - 我们很难集中知道有哪些键可以用。如果我们的应用中定义了非常多的键，时间长了都不记得了。
/// - 在包含属性包装器的视图之外，没有明显的方法来监控更改。如果我想在用户更改偏好后更新应用程序，该怎么办？
///
/// 考虑到这些缺点，我开始制定一份需求清单：
/// - 为了便于发现和阅读，所有首选项都应在一个地方定义。
/// - 我们会定义一个新的属性包装器，并且通过 key-path 来访问首选项，该 key-path 可以自动提示，而且还能自动推断出变量类型。
/// - 应该可以单独监控每个偏好键，只有在相关键发生变化时才更新视图
/// 新的属性包装器的功能应该与 @AppStorage 均等，主要就是也要提供 projectedValue 用于绑定。
///
///
/// https://www.avanderlee.com/swift/appstorage-explained

/// 首先，我们定义一个首选项容器。
final class Preferences {
    fileprivate let userDefaults: UserDefaults

    /// Sends through the changed key path whenever a change occurs.
    /// 发生更改时，通过更改的 key path 发送。
    /// PassthroughSubject (直通主题) 用于提供已更改的 key-path Stream，随后可以用它来监控更改情况。
    var preferencesChangedSubject = PassthroughSubject<AnyKeyPath, Never>()

    init(userDefaults: UserDefaults) {
        self.userDefaults = userDefaults
    }

    /// 为了方便，我们定义了一个静态的 standard 实例，它使用了 UserDefaults.standard。
    /// Preferences (偏好设置容器) 为标准存储 (standard) 定义了一个静态访问器。
    static let standard = Preferences(userDefaults: .standard)

    /// UserDefault 属性包装器在作者的这篇文章里介绍的：
    /// https://www.avanderlee.com/swift/property-wrappers/
    @UserDefault("should_show_hello_world")
    var shouldShowHelloWorld: Bool = false
}

@propertyWrapper
struct UserDefault<Value> {
    let key: String
    let defaultValue: Value

    var wrappedValue: Value {
        get { fatalError("Wrapped value should not be used.") }
        set { fatalError("Wrapped value should not be used.") }
    }

    // 这个就很像 @AppStorage 属性包装器的初始化器了。
    init(wrappedValue: Value, _ key: String) {
        self.defaultValue = wrappedValue
        self.key = key
    }

    public static subscript(
        _enclosingInstance instance: Preferences,
        wrapped wrappedKeyPath: ReferenceWritableKeyPath<Preferences, Value>,
        storage storageKeyPath: ReferenceWritableKeyPath<Preferences, Self>
    ) -> Value {
        get {
            let container = instance.userDefaults
            // 通过该下标访问外层实例的功能仍在审查中。它是最初的 "属性包装器 "提案的一部分，能否成为被接受的功能还有待观察。因此，请自行承担使用该功能的风险。
            let key = instance[keyPath: storageKeyPath].key
            let defaultValue = instance[keyPath: storageKeyPath].defaultValue
            return container.object(forKey: key) as? Value ?? defaultValue
        }
        set {
            let container = instance.userDefaults
            let key = instance[keyPath: storageKeyPath].key
            container.set(newValue, forKey: key)
            instance.preferencesChangedSubject.send(wrappedKeyPath)
        }
    }
}

@propertyWrapper
struct Preference<Value>: DynamicProperty {
    @ObservedObject private var preferencesObserver: PublisherObservableObject
    private let keyPath: ReferenceWritableKeyPath<Preferences, Value>
    private let preferences: Preferences

    init(_ keyPath: ReferenceWritableKeyPath<Preferences, Value>, preferences: Preferences = .standard) {
        self.keyPath = keyPath
        self.preferences = preferences
        let publisher = preferences
            .preferencesChangedSubject
            .filter { changedKeyPath in
                changedKeyPath == keyPath
            }.map { _ in () }
            .eraseToAnyPublisher()
        self.preferencesObserver = .init(publisher: publisher)
    }

    var wrappedValue: Value {
        get { preferences[keyPath: keyPath] }
        nonmutating set { preferences[keyPath: keyPath] = newValue }
    }

    var projectedValue: Binding<Value> {
        Binding(
            get: { wrappedValue },
            set: { wrappedValue = $0 }
        )
    }
}

final class PublisherObservableObject: ObservableObject {
    var subscriber: AnyCancellable?

    init(publisher: AnyPublisher<Void, Never>) {
        self.subscriber = publisher.sink(receiveValue: { [weak self] _ in
            self?.objectWillChange.send()
        })
    }
}

struct AppStorageAlternativeDemo1: View {
    @Preference(\.shouldShowHelloWorld) var shouldShowHelloWorld

    var body: some View {
        VStack {
            Text(shouldShowHelloWorld ? "Hello, world!" : "")
                .padding()
            Button("Change text") {
                shouldShowHelloWorld.toggle()
            }
            Toggle("Change text", isOn: $shouldShowHelloWorld)
        }
    }
}

#Preview {
    AppStorageAlternativeDemo1()
}
