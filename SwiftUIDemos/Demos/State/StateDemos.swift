//
//  StateDemosContentView.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/5.
//

import SwiftUI

// MARK: - StateDemo1

// 用户界面中的瞬时状态变更，请使用 State 属性包装器。
//
// See also:
// - https://developer.apple.com/documentation/swiftui/managing-user-interface-state
// - https://developer.apple.com/documentation/swiftui/state#overview
//
struct StateDemo1: View {
    /// 播放按钮，点击后可以根据当前播放状态切换文字。
    struct PlayButton: View {
        // 如果只是用于存储本页用到的瞬时变化的数据，使用 State 属性包装器。
        // 这里使用 private 是为了不要在实例化时更改这个状态值，
        // 因为那样可能会导致与 SwiftUI 提供的存储管理冲突。
        // SwiftUI 管理 isPlaying 状态属性的存储，
        // 当 isPlaying 发生变化时，依赖它的所有 View 都会自动更新。
        @State private var isPlaying = false

        // 也可以声明 State 实例变量并赋初始值，然后通过这个实例的 wrappedValue 进行读写。
        // 也同样可以达到视图自动更新的目的，
        // 因为将 State 这个属性包装器应用于被包装的对象 isPlaying，然后通过 isPlaying 直接访问包装器中的 wrappedValue 的方式，仅仅只是 Swfit 提供的语法糖。因此，真正自动状态管理起作用的仍然是 State 中的逻辑。
        // 但显然是上面的 shortcut 是最方便的，当我们在读取标注过 @State 的 isPlaying 变量上进行读写时
        // 会自动使用委托到 State 上的 wrappedValue 属性上进行读写。
        private var isPausing: State = .init(initialValue: true)

        var body: some View {
            VStack {
                // Using sugar
                Button(isPlaying ? "Pause" : "Play") {
                    isPlaying.toggle()
                }

                // Non-sugar
                Button(isPausing.wrappedValue ? "Play" : "Pause") {
                    isPausing.wrappedValue.toggle()
                }
            }
        }
    }

    var body: some View {
        PlayButton()
    }
}

// MARK: - StateDemo2

// 在子 View 中共享状态（1） - Share state with subviews
//
// 子 View 依赖父 View 中的状态，当父 View 中的状态发生变更后，子 View 会自动更新更新
// 但是在本例中，子 View 没有使用 @Binding 来包装依赖的状态（isPlaying），
// 由于 struct 是值类型的关系，它是不可变的，所以子 View 中无法修改这个依赖的状态 isPlaying。
// 如果子类也想要修改，请看下一个 Demo 中利用了 @Binding 这个属性包装器
// 得益于 @Binding 中的 nonmuting set，子 View 可以修改 isPlaying 了。
//
// See also：
// - https://developer.apple.com/documentation/swiftui/state#Share-state-with-subviews
//
struct StateDemo2: View {
    struct PlayButton: View {
        // 变量 isPlaying 用来接受父级传来的状态，一旦父级发生变化，该子 View 会自动更新
        // 注意，我们这里的 isPlaying 故意不用 State 属性包装器修饰，
        // 但是父类（PlayerView）中的 isPlaying 是一个 @State 属性包装器修饰的变量。
        var isPlaying = false

        var body: some View {
            Button(isPlaying ? "Pause" : "Play") {
                // 这里调用 toggle() 会抛出错误：
                // Cannot use mutating member on immutable value: 'self' is immutable
                // 这是因为在 Swift 中，结构体（struct）和枚举（enum）是值类型，
                // 它们的实例是不可变的。这意味着在结构体或枚举的方法中，你不能修改实例的属性，
                // 因为方法默认是不可变的（immutable）。如果你尝试在非变异方法中修改属性，编译器会报错。
                // 下一个例子会说明如何在子 View 中利用 @Binding 来更改状态变量。
                //                isPlaying = true
            }
            .padding()
            .border(.green)
        }
    }

    struct PlayerView: View {
        @State private var isPlaying: Bool = false // Create the state here now.

        var body: some View {
            VStack {
                // 这里传入的是 isPlaying 而不是 $isPlaying
                PlayButton(isPlaying: isPlaying)

                // 定义一个按钮点击后更新 isPlaying 值，
                // 我们发现，在父级更新 state 属性，依赖于它的子 View 会自动更新。
                // 但是子 View 内部是不能动态更新的。
                Button(isPlaying ? "Pause" : "Play") {
                    isPlaying.toggle()
                }
            }
            .padding()
            .border(.blue)
        }
    }

    var body: some View {
        PlayerView()
    }
}

// MARK: - StateDemo3

// 在子 View 中共享状态（2） - Share state with subviews
//
// 如果子类也想要修改，请看下一个 Demo 中利用了 @Binding 这个属性包装器。
// 得益于 @Binding 中的 nonmuting set，子 View 可以修改 isPlaying 了。
//
// See also：
// - https://developer.apple.com/documentation/swiftui/state#Share-state-with-subviews
//
struct StateDemo3: View {
    private struct PlayButton: View {
        // 使用 @Binding 时，不用指定初始值，而且要指定变量的类型（这里是 Bool）
        // 这里没有设置为 private var，因为该变量希望从父 View 中传过来
        // NOTE：这里虽然定义了 isPlaying:Bool，但是 isPlaying 真实的类型应该是 Binding<Bool>
        // 之所以能够这样定义，只是 Swift 提供的一种"语法糖" 而已。
        // 所以，外部传值时，需要传入的类型应该为 Binding<Bool>
        // State 这个属性包装器的 projectedValue 正是返回 Binding<Value> 类型的，
        // 所以父类实例化 PlayButton 时，应该传入 State 包装器上的 projectedValue，(在被包装 property 名称前加 $)
        @Binding var isPlaying: Bool

        var body: some View {
            Button(isPlaying ? "Pause" : "Play") {
                // 如果变量 isPlaying 没有应用 Binding 这属性包装器，它是不能直接被更改的
                // 因为 struct 是值类型，是不可变的。
                // 但是这里的 isPlaying.toggle() 为何不报错呢？
                // 这是因为：isPlaying 实际上是调用的是 Binding 示例上的 wrappedValue 的 setter，
                // 而这个 setter 是被定义为 nonmutating set 了，你可以在该 setter 方法中修改属性值，而不违反不可变性
                //
                // **关于 nonmutating set**：
                // 通过在 Swift 中，结构体（struct）和枚举（enum）是值类型，它们的实例是不可变的。
                // 这意味着在结构体或枚举的方法中，你不能修改实例的属性，因为方法默认是不可变的（immutable）。
                // 如果你尝试在非变异方法中修改属性，编译器会报错。
                // 但是，通过使用 nonmutating 关键字，你可以在值类型的方法中修改属性值，而不违反不可变性。
                // 它告诉编译器，在方法中可以修改属性的值，但不能修改自身实例的其他部分。
                // 这在属性包装器中非常有用，因为属性包装器通常用于值类型（如结构体），
                // 而且属性的设置器可能需要在方法中修改属性的值。
                // 通过使用 nonmutating set，你可以确保在值类型中修改属性时不违反不可变性。
                isPlaying.toggle()
            }
            .padding()
            .border(.green)
        }
    }

    struct PlayerView: View {
        // 创建一个状态变量，使用 State 这个属性包装器
        @State private var isPlaying: Bool = false

        var body: some View {
            VStack {
                // 关于这里为什么要传 $isPlaying，在 PlayButton 中有解释。
                PlayButton(isPlaying: $isPlaying)

                // 定义一个按钮点击后更新 isPlaying 值，
                // 我们发现，在父级更新 state 属性，依赖于它的子 View 会自动更新。
                // 但是子 View 内部是不能动态更新的。
                Button(isPlaying ? "Pause" : "Play") {
                    isPlaying.toggle()
                }
            }
            .padding()
            .border(.blue)
        }
    }

    var body: some View {
        PlayerView()
    }
}

// MARK: - StateDemo4

struct StateDemo4: View {
    //  表示状态的实体，需要遵循 ObservableObject
    class DataModel: ObservableObject {
        @Published var name = "Some Name"
        @Published var isEnabled = false
    }

    struct MySubView: View {
        @EnvironmentObject var model: DataModel

        var body: some View {
            Toggle(model.isEnabled ? "Enabled" : "Disabled", isOn: $model.isEnabled)
        }
    }

    struct MyView: View {
        // Create the state object
        // **dataModel 仅会在包含它的 View 的整个生命周期中实例化一次**
        // 如果你想存储值类型，比如 struct, string, integer or boolean，可以使用 @State
        // 在使用 State 包装状态时，如果仅在当前页使用，那非常简单；如果需要在子 View 中使用的话，
        // 子 View 中需要使用 @Binding 包裹状态变量，这样才能在子 View 中也触发更新，当然了，
        // 如果子 View 没有触发这个状态变量更新的需求，子 View 中就不需要使用 @Binding
        @StateObject private var dataModel: DataModel = .init()

        var body: some View {
            VStack {
                // 依赖了 Observable object 中的一个 @Published 属性 name
                // 当 name 发生变化时，SwiftUI 会自动更新这个 Text View
                Text(dataModel.name) // <- Updates when data model changes
                Toggle(dataModel.isEnabled ? "Enabled" : "Disabled", isOn: $dataModel.isEnabled)
                MySubView()
                    .environmentObject(dataModel)
            }
        }
    }

    var body: some View {
        MyView()
    }
}

// MARK: - StateDemo5

/// 这是我让 ChatGPT 帮我生成的一个 Demo
/// Prompt：请写一个利用 StateObject 和 EnvironmentObject 管理状态变更且在父子 View 之间双向绑定的例子。
struct StateDemo5: View {
    class UserSettings: ObservableObject {
        @Published var username: String = ""
    }

    struct ChildView: View {
        // 这里不需要赋值，因为要从 Environment 中读，
        // 这样的写法类似于 Java 中的依赖注入（Inject），
        // 前提是视图层级结构的父级或祖先 View 中存在这个状态数据
        @EnvironmentObject private var userSettings: UserSettings

        var body: some View {
            VStack {
                Text("Child View").font(.title)

                Text("Username: \(userSettings.username)")
            }
            .padding()
        }
    }

    struct ParentView: View {
        @StateObject private var userSettings = UserSettings()

        var body: some View {
            VStack {
                Text("Parent View")
                    .font(.title)

                TextField("Username", text: $userSettings.username)
                    .padding()
                    .textFieldStyle(.roundedBorder)

                ChildView()
            }
            .padding()
            .environmentObject(userSettings)
        }
    }

    var body: some View {
        ParentView()
    }
}

// MARK: - Previews

struct StateDemos_Previews: PreviewProvider {
    static var previews: some View {
        StateDemo1().previewDisplayName("StateDemo1")
        StateDemo2().previewDisplayName("StateDemo2")
        StateDemo3().previewDisplayName("StateDemo3")
        StateDemo4().previewDisplayName("StateDemo4")
        StateDemo5().previewDisplayName("StateDemo5")
    }
}
