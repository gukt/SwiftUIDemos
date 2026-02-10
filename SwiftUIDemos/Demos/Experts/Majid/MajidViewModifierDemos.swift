//
//  MajidViewModifierDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/30.
//
import Kingfisher
import SwiftUI

// MARK: - Helps

struct Repo {
    var name: String
    var avatar: String?
    var description: String?
}

// 要实现一个自定义的 ViewModifier 很简单，只用遵循 ViewModifier 协议即可，
struct Subheadline: ViewModifier {
    // 实现 body 函数。
    // 与 View 协议的 body 计算属性不同的是，该 body 函数带有一个 content 参数
    // 该 content 参数表示当前 ViewModifier 被应用到的目标 View
    func body(content: Content) -> some View {
        content
            // 看起来就是把 view body 中需要包装的那部分抄到这里来，
            // 不同的是这些 modifier 要在 参数 content 上进行调用
            .foregroundColor(.secondary)
            .font(.subheadline)
    }
}

extension View {
    /// 扩张一个便利方法，用以调用 subheadline 这个自定义的 ViewModifier。
    ///
    /// 如果你没有定义这个扩展的便利方法，也可以直接在 View 实例上应用：
    ///
    ///     Text("Hello")
    ///         .modifier(Subheadline())
    ///
    /// 而当我们扩展了 subheadline 后，调用会更方便（更贴近 Swift 一致的风格）
    ///
    ///     Text("Hello")
    ///         .subheadline()
    func subheadline() -> some View {
        modifier(Subheadline())
    }
}

// MARK: - ViewModifierDemo1

/// 演示应用自定义的 View Modifier 的几种方式。
struct ViewModifierDemo1: View {
    var body: some View {
        VStack {
            // 没有应用任何 Modifier 的 View
            Text("Hello")

            // 使用 modifier 方法应用我们自定义的 Subheadline 视图修改器
            Text("Hello").modifier(Subheadline())

            // 最普遍的方式是，通过在 View 上扩展一个便利方法来调用
            Text("Hello").subheadline()

            // 还可以使用 ModifiedContent 来将 modifier 应用到指定的 content
            // NOTE：content 并不是仅能为 View，还可以是 View Modifier，
            // 如果 content 是一个 ViewModifier，
            // 则 ModifiedContent 会将 content 和 modifier 指定的两个 modifier 进行合并。
            ModifiedContent(content: Text("Hello"), modifier: Subheadline())
        }
    }
}

// MARK: - ViewModifierDemo2

struct MyCustomModifier: ViewModifier {
    func body(content: Content) -> Never {
        fatalError("This modifier is intended to have no body")
    }
}

/// 演示应用自定义的 View Modifier 的几种方式。
struct ViewModifierDemo2: View {
    var body: some View {
        VStack {
            Text("ViewModifierDemo2")
                .modifier(MyCustomModifier())
        }
    }
}

// MARK: - ViewModifierDemo3

struct Countable: ViewModifier {
    @State private var count = 0

    func body(content: Content) -> some View {
        HStack {
            content
            Text("\(count)")
        }
        .onTapGesture {
            count = count + 1
        }
    }
}

/// 演示 ViewModifier 中可以有状态变量。
struct ViewModifierDemo3: View {
    var body: some View {
        Text("Hello")
            .modifier(Countable())
    }
}

// MARK: - MajidViewModifierDemo1

struct MajidViewModifierDemo1: View {
    let repo: Repo

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading) {
                Text(repo.name)
                    .font(.headline)
                Text(repo.description ?? "")
                    // 以下两个 modifier 经常组合一起使用，
                    // 我们可以将他们定义到一个自定义的 ViewModifier 中，请见 demo2
                    .foregroundColor(.secondary)
                    .font(.subheadline)
            }
        }
    }
}

// MARK: - MajidViewModifierDemo2

struct MajidViewModifierDemo2: View {
    let repo: Repo

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading) {
                Text(repo.name)
                    .font(.headline)

                Text(repo.description ?? "")
                    // 每次调用自定义的 modifier，还要通过 modifier 进行，显得不够优雅，
                    // 我们希望像 SwiftUI 中大多数 modifier 那样调用，
                    // 比如：.font(...), .foregroundColor(...) ，
                    // 实际上，它们都只是在 View 上扩展的函数，内部对还是通过 .modifier(MyCustomModifier()) 进行包装的
                    // 请看 demo3 中进行了一些改造
                    // modifier(_:) 的作用是：
                    // Applies a modifier to a view and returns a new view.
                    // 应用一个 Modifier 到当前调用 modifier(_:) 方法的这个 view 上，返回一个新的 View
                    // 它返回的新的 View 的类型是： ModifiedContent<Self, T>
                    // 请看下面的一个 Text view，我们尝试使用 ModifiedContent
                    .modifier(Subheadline()) // <- Here

                // 这里我们使用 ModifiedContent 让指定的视图（content 参数指定的）应用一个指定的 modifier，
                // 我们看到和上面调用 modifier(_:) 效果是一样的。
                // 但平时我们一般不这样用，多了一个层级，很麻烦，显然没有上面的好
                // 但是上面使用 modifier 也很不 SwiftUI，我们还可以更进一步通过在 View 上扩展一个自定义的实例方法来调用自定义的 ViewModifier，请看 demo3
                ModifiedContent(
                    content: Text(repo.description ?? ""),
                    modifier: Subheadline()
                )
            }
        }
    }
}

// MARK: - MajidViewModifierDemo3

struct MajidViewModifierDemo3: View {
    let repo: Repo

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading) {
                Text(repo.name)
                    .font(.headline)

                Text(repo.description ?? "")
                    .subheadline() // <- Here, 清爽多了，不是吗？
            }
        }
    }
}

// MARK: - MajidKingFisherModifierDemo1

extension Image {
    // 定义一个便利方法，应用指定的 RemoteImageModifier 到当前 Image 上。
    func fetchingRemoteImage(from url: URL) -> some View {
        // 更常用的方式是使用 modifier() 来应用指定的 ViewModifier：
        // modifier(RemoteImageModifier(url: url))
        // 这里演示使用 ModifiedContent()，效果是一样的。
        ModifiedContent(content: self, modifier: RemoteImageModifier(url: url))
    }
}

extension View {
    // 将 View 视图类型进行擦除，为外部调用提供更大的灵活性
    func eraseToAnyView() -> AnyView {
        return AnyView(self)
    }
}

struct RemoteImageModifier: ViewModifier {
    let url: URL
    //  ViewModifier 内部可以使用状态变量
    @State private var fetchedImage: UIImage? = nil

    // 主要逻辑是：
    // 如果 fetchedImage 不为 null（表示上次已经加载过并且缓存在该 View 里了） 就立即返回该 Image（同时设定为 resizable）
    // 否则，就调用 fetch 函数，开始从指定的地址加载图片
    func body(content: Content) -> some View {
        if let image = fetchedImage {
            return Image(uiImage: image)
                .resizable()
                .eraseToAnyView()
        }

        // 由于该自定义的 ViewModifier 会被应用到 Image 上，所以这里的 content 就是那个 Image
        return content
            // 当 View 出现的时候（一开始显示一个占位符 Image），就执行 fetch 函数
            .onAppear(perform: fetch)
            .eraseToAnyView()
    }

    private func fetch() {
        KingfisherManager.shared.retrieveImage(with: url) { result in
            self.fetchedImage = try? result.get().image
        }
    }
}

struct MajidKingFisherModifierDemo1: View {
    let repo: Repo

    var body: some View {
        HStack(alignment: .top) {
            Image(systemName: "photo") // <- placeholder
                .fetchingRemoteImage(from: URL(string: repo.avatar!)!)
                .frame(width: 150, height: 150)

            VStack(alignment: .leading) {
                Text(repo.name)
                    .font(.headline)
                Text(repo.description ?? "")
                    .font(.subheadline)
            }
        }
    }
}

// MARK: - Previews

/// https://swiftwithmajid.com/2019/08/07/viewmodifiers-in-swiftui/
/// https://github.com/onevcat/Kingfisher
struct MajidViewModifierDemos_Previews: PreviewProvider {
    static let repo = Repo(name: "gukt/blog", description: "Gukt's blog")

    static var previews: some View {
        Group {
            ViewModifierDemo1().previewDisplayName("demo-1")
            ViewModifierDemo2().previewDisplayName("demo-2")
            ViewModifierDemo3().previewDisplayName("demo-3")
        }

        MajidViewModifierDemo1(repo: repo).previewDisplayName("demo1")
        MajidViewModifierDemo2(repo: repo).previewDisplayName("demo2")
        MajidViewModifierDemo3(repo: repo).previewDisplayName("demo3")

        MajidKingFisherModifierDemo1(
            repo: .init(name: "gukt/blog", avatar: "https://images.unsplash.com/photo-1688019984360-50d40dfa955a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=687&q=80")
        )
    }
}
