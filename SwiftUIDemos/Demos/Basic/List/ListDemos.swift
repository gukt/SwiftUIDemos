//
//  ListDemosContentView.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/6.
//

import SwiftUI

// MARK: Common types

struct Ocean: Identifiable, Hashable {
    let name: String
    let id = UUID()
}

var oceans = [
    Ocean(name: "Pacific"),
    Ocean(name: "Atlantic"),
    Ocean(name: "Indian"),
    Ocean(name: "Southern"),
    Ocean(name: "Arctic")
]

// MARK: Demo Views

/// 创建一个层级列表。
///
/// See also:
/// - https://developer.apple.com/documentation/swiftui/list#Creating-hierarchical-lists
struct ListDemo7: View {
    struct FileItem: Hashable, Identifiable, CustomStringConvertible {
        var id: Self { self }
        var name: String
        var children: [FileItem]? = nil
        var description: String {
            switch children {
            case nil:
                return "📄 \(name)"
            case .some(let children):
                return children.isEmpty ? "📂 \(name)" : "📁 \(name)"
            }
        }
    }

    let fileHierarchyData: [FileItem] = [
        FileItem(name: "users", children:
            [FileItem(name: "user1234", children:
                [FileItem(name: "Photos", children:
                    [FileItem(name: "photo001.jpg"),
                     FileItem(name: "photo002.jpg")]),
                FileItem(name: "Movies", children:
                    [FileItem(name: "movie001.mp4")]),
                FileItem(name: "Documents", children: [])]),
            FileItem(name: "newuser", children:
                [FileItem(name: "Documents", children: [])])]),
        FileItem(name: "private", children: nil)
    ]
    var body: some View {
        List(fileHierarchyData, children: \.children) { item in
            Text(item.description)
        }
    }
}

/// 多维度列表示例
///
/// TODO 实现点击按钮后动态切换预先配置在候选列表中的“列表样式”
///
/// See also:
/// - https://developer.apple.com/documentation/swiftui/list#Supporting-multidimensional-lists
struct ListDemo6: View {
    struct Sea: Hashable, Identifiable {
        let name: String
        let id = UUID()
    }

    struct OceanRegion: Identifiable {
        let name: String
        let seas: [Sea]
        let id = UUID()
    }

    private let oceanRegions: [OceanRegion] = [
        OceanRegion(name: "Pacific",
                    seas: [Sea(name: "Australasian Mediterranean"),
                           Sea(name: "Philippine"),
                           Sea(name: "Coral"),
                           Sea(name: "South China")]),
        OceanRegion(name: "Atlantic",
                    seas: [Sea(name: "American Mediterranean"),
                           Sea(name: "Sargasso"),
                           Sea(name: "Caribbean")]),
        OceanRegion(name: "Indian",
                    seas: [Sea(name: "Bay of Bengal")]),
        OceanRegion(name: "Southern",
                    seas: [Sea(name: "Weddell")]),
        OceanRegion(name: "Arctic",
                    seas: [Sea(name: "Greenland")])
    ]

    @State private var singleSelection: UUID?

    @State private var listStyle: (any ListStyle)?
    @State private var selectedStyleIndex = 0
    var availableListStyles: [any ListStyle] = [
        .automatic,
//        .grouped,
//        .insetGrouped,
        .plain,
        .inset,
        .sidebar
    ]

    var body: some View {
        NavigationView {
            // In iOS 15, iPadOS 15, and tvOS 15 and earlier,
            // lists support selection only in edit mode, even for single selections.
            // List 可以在第一个参数中指定数据集合，也可以不用指定，而在内部使用 ForEach，
            // https://developer.apple.com/documentation/swiftui/list#Supporting-multidimensional-lists
            List(oceanRegions, selection: $singleSelection) { region in
                Section(header: Text("Major \(region.name) Ocean Seas")) {
                    ForEach(region.seas) { sea in
                        Text(sea.name)
                    }
                }
            }

            // 我们可以指定不同的样式:
            // automatic - 默认，列表项显示在 Card 中（白色背景，有水平 padding）
            // grouped: 和 automatic 类似，但 card 没有外边距
            // plain: 不以 card 形式形式,
            // inset: 和 plain 类似，不过背景色为白色，而 plain 显示效果默认为灰色背景。
            // sidebar：Section 会显示手风琴效果（可展开关闭）
            // carousel, elliptical, : watchOnly
            // bordered: macOS 12.0+
            //            .listStyle(availableListStyles[selectedStyleIndex % availableListStyles.count])
            .navigationTitle("Ocean and seas")
        }
    }
}

/// Simplest list
struct ListDemo1: View {
    var body: some View {
        Form {
            // 使用给定的内容创建列表
            List {
                Text("A List Item")
                Text("A Second List Item")
                Text("A Third List Item")
            }

            List {
                // 可以遍历一个 Range，如果是闭区间 [a, b] (a ≤ x ≤ b)，此时需要指定 id 参数
                // 这里的 id 为 Path Expression （KeyPath，路径表达式）
                ForEach(1 ... 3, id: \.self) {
                    // 这里使用的是 Swift 语言提供的 “速记参数名”（Shorthand Argument Names）
                    // Swift 自动为内联闭包提供了参数的简写名称，可以通过 $0、 $1、 $2等名称来引用闭包参数的值。
                    // 这样我们就不用提供闭包表达式参数了。
                    Text("Foo-\($0)")
                }
            }

            List {
                // 如果是开区间 [1,5) 则不用指定 id 参数
                // NOTE：这里提供了闭包表达式参数名，而没有使用上例中使用的 “速记参数名 $0”
                ForEach(1 ..< 3) { num in
                    Text("Bar-\(num)")
                }
            }

            // 如果某些 Row 需要和其他行隔开（分段显示），请将他们放到 Section 中
            Section {
                List {
                    ForEach(1 ..< 3) {
                        Text("Baz-\($0)")
                    }
                }
            } header: {
                Text("List 3 (automatic capitalized)")
            } footer: {
                Text("Footer description goes here.")
            }
        }
    }
}

struct ListDemo2: View {
    @State private var isReminderEnabled = false
    @State private var isShowingFavouriteHelp = false
    @State private var language = 0
    @State private var colorMode = 0
    @State private var brightness: Double = 50
    @State private var selectedFlavor: Flavor = .chocolate
    @State var alarms = [
        Alarm(isOn: true, name: "Morning"),
        Alarm(isOn: false, name: "Evening")
    ]

    struct Alarm: Hashable, Identifiable {
        var id = UUID()
        var isOn = false
        var name = ""
    }

    var body: some View {
        NavigationView {
            List {
                Section {
                    Toggle("开启提醒", isOn: $isReminderEnabled)

                    Toggle("开启提醒", isOn: $isReminderEnabled)
                        // 这是默认的风格，可不指定
                        .toggleStyle(.automatic)
                    // 在 iOS， iPad 上这个是 Toggle 的默认风格
                    // 你应用 .automatic 也是指向这个 switch 风格
                    Toggle("开启提醒", isOn: $isReminderEnabled)
                        .toggleStyle(.switch)

                    // 按钮样式的 Toggle，选中会高亮显示按钮
                    Toggle("开启提醒", isOn: $isReminderEnabled)
                        .toggleStyle(.button)

//                    Toggle("开启提醒", isOn: $isReminderEnabled)
//                        // 👇🏻 'checkbox' is unavailable in iOS
//                        // macOS 10.15+
//                        .toggleStyle(.checkbox)

                    // @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
                    Toggle(sources: $alarms, isOn: \.isOn) {
                        Text("Enable all alarms")
                    }

                    Text("\(alarms.description)")
                }

                Section {
                    Text("我的收藏").badge(3)

                    NavigationLink {
                        Text("收藏列表页面")
                    } label: {
                        // badge 的值如果为 0 则不显示
                        Text("我的收藏").badge(0)
                    }

                    Text("我的收藏").badge(4).foregroundColor(.blue)
                    Text("我的收藏").foregroundColor(.blue).badge(5)
                    Text("我的收藏").foregroundColor(.blue).badge(6).foregroundColor(.red)

                    Label("我的收藏", systemImage: "heart").badge(7)
                    Label("我的收藏", systemImage: "heart").foregroundColor(.green).badge(8)
                    Label { Text("我的收藏") } icon: {
                        Image(systemName: "heart").foregroundColor(.purple)
                    }.badge(9)

                    Label {
                        Text("我的收藏")
                        Image(systemName: "info.circle")
                            .onTapGesture {
                                isShowingFavouriteHelp.toggle()
                            }
                            .popover(isPresented: $isShowingFavouriteHelp) {
                                Text("😡😡 干嘛？找抽啊？")
                            }
                    } icon: {
                        Image(systemName: "heart")
                    }.badge(10)
                }

                Section("通知风格") {
                    HStack {
                        Image(systemName: "map").foregroundColor(.red)
                        VStack(alignment: .leading) {
                            Text("地图")
                            Text("横幅、声音、标记").foregroundColor(.gray).font(.caption2)
                        }
                        Spacer()
                        Image(systemName: "mappin.and.ellipse").foregroundColor(.purple)
                    }
                }

                Section("亮度") {
                    HStack {
                        Image(systemName: "sun.min.fill")
                        Slider(value: $brightness, in: 0 ... 100, step: 1)
                        Image(systemName: "sun.max.fill")
                    }.foregroundColor(.gray)
                }

                // Picker 用于显示一个下拉菜单，默认为菜单风格
                // 这里的 tag 用于指定 picker option 的值，需要和 language 变量的类型一致
                Picker("语言", selection: $language) {
                    Text("简体中文").tag(0)
                    Text("English").tag(1)
                }

                // 如果在 Picker 内部使用 ForEach，则不用手动指定 tag，直接使用 id 来作为 tag 值
                Picker("Flavor", selection: $selectedFlavor) {
                    // ForEach使用每个选项的 自动将标签分配给选择视图id。
                    // 这是可能的，因为 Flavor 符合 Identifiable 协议。
                    ForEach(Flavor.allCases) { flavor in
                        Text(flavor.rawValue.capitalized)
                    }
                }

                // 也可以通过 pickerStyle 修改器，让 picker 以 inline 样式显示
                // 也就是 picker 的每个 item 作为一个 list item 显示
                Picker("语言", selection: $language) {
                    Text("简体中文").tag(0)
                    Text("English").tag(1)
                }.pickerStyle(.inline)

                // Pick 而不支持多选，如果你要实现类似 inline style picker 的多选，需要自己包装一下

                // 让 Picker 显示的 menu items 带上图标
                Picker("颜色模式", selection: $colorMode) {
                    Text("跟随系统").tag(0)
                    Label("深色", systemImage: "moon.stars").tag(1)
                    Label("浅色", systemImage: "sun.max").tag(2)
                }
            }
        }
    }
}

struct ListDemo3: View {
    var body: some View {
        // 被遍历的每个元素如果没有实现 Identifiable 协议，则需要添加 id 参数
        // 否则会报错：Initializer 'init(_:rowContent:)' requires that 'Ocean' conform to 'Identifiable'
        // 由于 Ocean 类型实现了 Identifiable 协议，**所以这里的 id 参数可以省略不指定**。
        List(oceans, id: \.self) {
            Text("\($0.name)")
        }
    }
}

/// 列表多选
struct ListDemo4: View {
    // 用于管理视图中瞬时状态变更最简单的方式就是使用 State wrapper
    @State private var multiSelection = Set<UUID>()

    var body: some View {
        VStack {
            NavigationView {
                // 指定了 selection 参数，表示该 List 允许多选
                // 当点击 List Item 时，默认会变成 Selected 状态（背景变为灰色）
                // 当点击 Edit 按钮时，List 会进入编辑模式（文本前面显示 checkbox），
                // 同时 Edit 按钮文本变为 Done
                // https://developer.apple.com/documentation/swiftui/list/
                List(oceans, selection: $multiSelection) {
                    Text($0.name)
                }
                // 为被修饰视图（此处为 List）配置一个导航标题 （显示在列表的上方，toolbar 的下方）
                // 导航标题用于直观地显示当前界面的导航状态，
                // 在 iOS 和 watchOS 上，当视图导航到导航视图内部时，该视图的标题会显示在导航栏中。
                .navigationTitle("Oceans")
                // 顶部 toolbar 右上角添加一个 EditButton
                // 添加 EditButton 是进入编辑模式的一种方式；另一种方式是通过修改 editMode 值
                // NOTE: 在 mac 或 iPad 等有鼠标和键盘的设备上，使用键盘配合鼠标就可以实现多选，不用进入编辑模式
                .toolbar { EditButton() }
            }
            // 用于动态显示当前已选条目数
            Text("\(multiSelection.count) selections")
        }
    }
}

/// TODO 这个 demo 没有显示
///
/// See also:
/// - https://developer.apple.com/documentation/swiftui/list/
struct ListDemo5: View {
    @State private var multiSelection = Set<UUID>()
    //    @EnvironmentObject var store: OceanStore

    // 自定义一个 Store，遵循 ObservableObject 协议
    // 用以发布 Ocean 变更以及加载数据等操作（类似于 Pinia）
    class OceanStore: ObservableObject {
        @Published var oceans = [Ocean]()
        func loadStats() async {
            oceans = [
                Ocean(name: "Pacific"),
                Ocean(name: "Atlantic"),
                Ocean(name: "Indian"),
                Ocean(name: "Southern"),
                Ocean(name: "Arctic")
            ]
        }
    }

    struct MyListView: View {
        @EnvironmentObject var store: OceanStore

        var body: some View {
            NavigationView {
                List(store.oceans) { ocean in
                    HStack {
                        Text(ocean.name)
                        Text("\(ocean.name) stats.")
                        //                    StatsSummary(stats: ocean.stats) // A custom view for showing statistics.
                    }
                }
                // 要想使用标准的下拉刷新功能，请使用 refreshable modifier
                // 当用户向下拖动列表顶部时，SwiftUI 会显示刷新控件并执行指定的操作。
                // 在 action 闭包中，使用一个 await 表达式，返回一个异步结果。
                // 在异步操作执行过程中，刷新指示器（Refresh Indicator）会一直显示。
                .refreshable {
                    await store.loadStats()
                }
                .navigationTitle("Oceans")
            }
        }
    }

    var body: some View {
        MyListView()
            .environmentObject(OceanStore())
    }
}

struct TextFieldDemoView1: View {
    @State private var username = ""
    @State private var isEditing: Bool = false

    var textFieldBorder: some View {
        RoundedRectangle(cornerRadius: 16)
            .strokeBorder(
                LinearGradient(
                    gradient: .init(
                        colors: [.red, .blue]
                    ),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ),
                lineWidth: isEditing ? 4 : 2
            )
    }

    var body: some View {
        VStack {
            // 第一个参数 title 表示 Placeholder
            // 第二个参数 text，表示输入框的内容，类型为 Binding<String>，
            // 所以我们将其绑定的到 State 属性包装器的 projectedValue 上
            TextField("请输入密码", text: $username)
                .padding(10)
                .border(.red)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                // 指定 text & placeholder 的样式
                .font(.title.weight(.semibold))
                // 指定内容文本颜色
                .foregroundColor(.blue)
                // 多行显示时，每行文本之间的对齐方式，leading 表示左对齐
                .multilineTextAlignment(.leading)
                // 默认会自动将首字母大写，这里设置为 .none 表示不要首字母大写
                // 此函数参数类型为 UITextAutocapitalizationType，它是一个枚举值：
                // none, words, sentences, all characters
                .autocapitalization(.none)
                // 指定弹出的软键盘类型（即决定键盘按键布局）, 这里设置为邮箱地址
                // 则小键盘上会多出 @ 和 . 以供我们便捷地输入邮箱地址
                // 如果设置为 numberPad 则按键全部为数字
                .keyboardType(UIKeyboardType.emailAddress)
                // 关闭自动纠错，默认 false，表示会自动纠错
                // 比如你输入 enviroment 后，当你按下空格时，enviroment 会被自动纠错为 environment
                .disableAutocorrection(false)
                // 设置输入框的样式，参数类型为 TextFieldStyle（这是一个协议）
                // 因此需要传入一个遵循 TextFieldStyle 协议的对象
                // SwiftUI 中默认实现了三个遵循 TextFieldStyle 协议的类型：
                // - DefaultTextFieldStyle: 默认的样式
                // - PlainTextFieldStyle：同默认的样式，没有边框，没有背景色，text 为空时显示的 title 为灰色，title 有值时，显示 title 且默认为黑色；
                // - RoundedBorderTextFieldStyle: 带一个细细的和 hint 颜色（默认灰色）相同的矩形边框
                // Swift 为我们将以上三种实现，都通过扩展（extension）的形式
                // 写到 TextFieldStyle 类型的三个 static 属性上去了，所以我们可以直接通过
                // TextFieldStyle.automatic、TextFieldStyle.plain、
                // TextFieldStyle.roundedBorder 调用
                //
                // 注意：
                // 1. 在 iOS 中，DefaultTextFieldStyle 和 PlainTextFieldStyle 表现形式一样；
                // 但是在 MAC 中 DefaultTextFieldStyle 与 PlainTextFieldStyle 不同
                //
                // 2. 该 modifier 是定义在 View 上的，而不是 TextField 上。
//                .textFieldStyle(.roundedBorder)
//                .tint(.red)
                .background(textFieldBorder)

            // 由于 TextField 内容发生变化时，username 值就会发生变化，
            // SwiftUI 会自动更新界面，所以这里的文本会同步发生变化。
            // 点击预览窗口中的"播放"键，可以输入文字看看效果
            Text("你输入的值为: \(username)")
        }
    }
}

/// 多种不同的列表样式
///
struct ListStyleDemo1: View {
    var body: some View {
        Text("TODO ListTyleDemo1")
    }
}

/// 长按列表项显示 ContextMenu
struct ListDemo8: View {
    var body: some View {
        VStack {
            Text("Hello")
                .contextMenu {
                    Button {
                        // Add this item to a list of favorites.
                    } label: {
                        Label("Add to Favorites", systemImage: "heart")
                    }

                    Button {
                        // Open Maps and center it on this item.
                    } label: {
                        Label("Show in Maps", systemImage: "mappin")
                    }
                }
            List {
                Group {
                    Text("Hello")
                    Text("World")

                    // Label 在列表中时，icon 变成在 text 的前面，
                    Label("Delete", systemImage: "trash")
                        .foregroundColor(.red)
                }
                // 这里只是简单演示，所以使用 Group 为每个项加上 context menu
                // 但是这里获取不到是哪一项，一般我们在 List 内的 ForEach 中使用就可以准确获取哪一项上长按了
                .contextMenu {
                    // https://stackoverflow.com/questions/58467846/how-to-configure-contextmenu-buttons-for-delete-and-disabled-in-swiftui
                    // 使用 Section 可为菜单分组
                    Section {
                        Button {
                            // Add this item to a list of favorites.
                        } label: {
                            Label("Edit", systemImage: "pencil")
                        }

                        Button(role: .destructive) { // <- Working
                        } label: {
                            Label("Delete", systemImage: "trash")
                                .foregroundColor(.red) // <- Not working
                        }
                    }

                    Button {} label: {
                        Label("Call", systemImage: "phone")
                    }.disabled(true)

                    Menu("Move to") {
                        Button {} label: {
                            Label("Call", systemImage: "phone")
                        }.disabled(true)

                        Button {} label: {
                            Label("Call", systemImage: "phone")
                        }.disabled(true)
                    }

                    Section {
                        Button(role: .cancel) {} label: {
                            Label("Cancel", systemImage: "trash")
                        }
                    }
                }
            }
        }
    }
}

struct ListDemo9: View {
    @State private var selectedItems: Set<Int> = []

    var body: some View {
        Text("Selected items: \(selectedItems.description)")
        List(selection: $selectedItems) {
            ForEach(0 ..< 10) { index in
                Text("Item \(index)")
            }
        }
    }
}

struct ListDemos: View {
    var body: some View {
//        ListDemo1()
        ListDemo2()
//        ListDemo3()
//        ListDemo4()
//        ListDemo5()
//        ListDemo6()
//        ListDemo7()
//        ListDemo8()

//        ListStyleDemo1()

//        LabelDemoView1()

//        TextFieldDemoView1()
    }
}

struct ListDemos_Previews: PreviewProvider {
    static var previews: some View {
        ListDemos()
    }
}
