//
//  UserDefaultsDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/12/3.
//

import SwiftUI

/// @AppStorage 在视图中的行为同@State 很类似，其值变化时将导致与其依赖的视图无效并进行重新绘制。
///
/// @AppStorage 声明时需要指定在 UserDefaults 中保存的键名称（Key）以及默认值。因为指定的键不一定有值，所以我们可以将默认值在定义变量时就给变量赋值，这个值就是当从 UserDefaults.standard 中取不到时的默认值。 默认值可以在变量的后面指定，也可以通过构造器的第一个参数 wrappedValue 来指定。建议使用前者，因为那样更符合我们变量赋值的习惯。如果不指定默认值，就需要将类型定义为 Optional 的。
///
///  @AppStorage 默认情况下监控的是 UserDefaults.standard
///
/// 重要：@AppStorage 会将你的数据写入 UserDefaults，这不是一个安全的存储空间。因此，你不应该使用 @AppStorage 保存任何个人数据，因为这些数据很容易被提取出来。
///
///
/// 为了效率的考量，UserDefaults 中的数据在发生变化时并不会立即持久化，系统会在认为合适的时机才将数据保存在硬盘中。因此，可能发生数据不能完全同步的情况，严重时有数据彻底丢失的可能。尽量不要在其中保存会影响 App 执行完整性的关键数据，在出现数据丢失的状况下，App 仍可根据默认值正常运行。（https://fatbobman.com/posts/appstorage/)
///
/// 尽管 @AppStorage 是作为 UserDefaults 的属性包装器存在的，但@AppStorage 并没有支持全部的property list数据类型，目前仅支持：Bool、Int、Double、String、URL、Data（UserDefaults 支持更多的类型）。（https://fatbobman.com/posts/appstorage/)
///
/// 除了上述的类型外，@AppStorage 还支持符合RawRepresentable协议且RawValue为Int或String的数据类型。通过增加RawRepresentable协议的支持，我们可以在@AppStorage 中读取存储原本并不支持的数据类型。 （https://fatbobman.com/posts/appstorage/)
///
/// https://www.hackingwithswift.com/quick-start/swiftui/what-is-the-appstorage-property-wrapper
///
struct UserDefaultsDemo1: View {
    // @AppStorage 的第一个参数指定 UserDefaults 中的键名，你也可以通过构造器指定默认值，本例使用的是变量赋值的方式指定默认值的。
    @AppStorage("username") var username: String = "Anonymous"

    var body: some View {
        VStack {
            Text("Hello \(username)")

            Button("John Doe") {
                username = "John Doe"
            }

            Button("Big Monster") {
                // 不用属性包装器更改值，而是使用 UserDefaults.standard.setValue(_:forKey:) 更改指定 key 的值 也是一样的，只要值发生了变化，界面立即就会被刷新。
                UserDefaults.standard.setValue("Big Monster", forKey: "username")
            }
        }
    }
}

struct UserDefaultsDemo1_1: View {
    // 设置默认值的第二种方法是通过 AppStorage 构造器的第一个参数 wrappedValue 来设置，但显然没有上面那种方法优雅。
    @AppStorage(wrappedValue: "Anonymous", "username_no_init_value_123") var username: String

    var body: some View {
        VStack {
            Text("Hello \(username)")

            Button("John Doe") {
                username = "John Doe"
            }
        }
    }
}

/// 你也可以让它监视某个应用程序组。
///
/// https://www.hackingwithswift.com/quick-start/swiftui/what-is-the-appstorage-property-wrapper
struct UserDefaultsDemo1_2: View {
    // 你也可以让它监视某个应用程序组，就像这样：
    @AppStorage("username", store: UserDefaults(suiteName: "group.com.hackingwithswift.unwrap"))
    var username: String = "Anonymous"

    var body: some View {
        VStack {
            Text("Hello \(username)")

            Button("John Doe") {
                username = "John Doe"
            }
        }
    }
}

struct UserDefaultsDemo2: View {
    @AppStorage("username") var username: String = "Anonymous"

    var body: some View {
        VStack {
            Text("Hello \(username)")

            Button("Random") {
                username = "John #\(Int.random(in: 1 ... 100))"
            }
        }
        // 我们可以使用 defaultAppStorage 指定默认的 AppStorage
        .defaultAppStorage(.standard)
    }
}

// #Preview { UserDefaultsDemo1() }
// #Preview { UserDefaultsDemo1_1() }
// #Preview { UserDefaultsDemo1_2() }
#Preview { UserDefaultsDemo2() }
