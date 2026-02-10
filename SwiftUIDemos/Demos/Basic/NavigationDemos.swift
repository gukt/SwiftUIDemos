//
//  NavigationDemosContentView.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/6.
//

import SwiftUI

// MARK: - NavigationDemo1

struct NavigationDemo1: View {
    var body: some View {
        // 可以使用 NavigationStack 替换这里的 NavigationView，表现上没有任何变化
        NavigationView {
            // destination 参数是一个闭包，用以指定导航目的地
            NavigationLink(destination: {
                SecondPage()
            }, label: {
                Text("前往第二个页面")
            })
            // 必须放在 NavigationView 内部，用以指定导航标题
            // 导航标题是 Toolbar 下面显示的那个大标题
            .navigationTitle("第一个页面")
        }
        // 标题不能指定到这里
        .navigationTitle("这是个无效的标题")
    }

    struct SecondPage: View {
        var body: some View {
            ScrollView {
                NavigationLink { // 直接指定 destination 闭包，表示要导航的目的地 View
                    ThirdPage()
                } label: {
                    Text("前往第三个页面")
                }
                .frame(width: .infinity, height: 1000)
                // navigationTitle 是用来控制本页显示的标题的，
                // 该标题显示在本页顶部导航栏，同时也作为后续页面的返回按钮的标题。
                // 如果本页没有指定 navigationTitle，则导航到下一页时，在导航栏的 leading 处显示的是 back。
                // 而 navigationBarTitleDisplayMode 是用来控制标题显示的默认是的，默认显示为大标题模式。
                // TRY IT：放开这里的注释看看有什么不同？
                //            .navigationTitle("第二个页面")
            }
        }
    }

    struct ThirdPage: View {
        var body: some View {
            Text("第三个页面")
        }
    }
}

// MARK: - NavigationDemo2

struct NavigationDemo2: View {
    var body: some View {
        // 可以使用 NavigationStack 替换这里的 NavigationView，表现上没有任何变化
        NavigationStack {
            // destination 参数是一个闭包，用以指定导航目的地
            NavigationLink(destination: {
                Color.red
                    .overlay {
                        Text("aaa")
                    }
            }, label: {
                Text("Go to the next page")
            })
            // 必须放在 NavigationView 内部，用以指定导航标题
            .navigationTitle("First Page")
        }
    }
}

// MARK: - NavigationDemo3

struct NavigationDemo3: View {
    var colors: [Color] = [
        .red,
        .orange,
        .yellow,
        .green,
        .cyan,
        .blue,
        .purple
    ]

    var body: some View {
        NavigationView {
            // 使用 List 配合 ForEach 显示多个 NavigationLink，每行显示一个颜色的名称，点击后，进入指定的目标页面
            // 目标页面效果为：全覆盖屏幕的背景（以不同颜色作为背景） + 上层显示的文本（颜色名称）
            List {
                ForEach(colors, id: \.description) { color in
                    NavigationLink { // distination 闭包
                        // color 本身也是一个 view。
                        // edgesIgnoringSafeArea 是 View 上扩展的，所以它对所有 view 都有效，表示忽略安全区域边界（默认所有 view 都显示在安全区域）
                        color.edgesIgnoringSafeArea(.all)
                            // 添加一个 overlay，显示在 color 的上层，这就形成了一个背景为 color 且覆盖整个屏幕，color 的上面显示以下指定的文本的效果。
                            .overlay(
                                Text("Hello, World!")
                                    .foregroundColor(.white)
                            )
                    } label: {
                        // 因为 color 遵循 CustomStringConvertible 协议，所以可以通过 description 来获取 color 对应的名称，使用 capitalized 将字符串的首字母大写。
                        Text(color.description.capitalized)
                            .foregroundColor(color)
                    }
                }
            }
            .navigationTitle("Rainbow Colors")
            // 关于 navigationViewStyle 请见：https://zhuanlan.zhihu.com/p/528278554
            #if os(iOS)
            .navigationViewStyle(.stack)
            #endif
        }
    }
}

// MARK: - NavigationDemo4

struct NavigationDemo4: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Mint", value: Color.mint)
                NavigationLink("Pink", value: Color.pink)
                NavigationLink("Teal", value: Color.teal)
            }
            // 只能用在 NavigationStack 中，
            // 如果将上面改为 NavigationView，页面上的 NavigationLink 会显示灰色。
            .navigationDestination(for: Color.self) { color in
                ColorDetail(color: color)
            }
            .navigationTitle("Colors")
        }
    }

    struct ColorDetail: View {
        let color: Color

        var body: some View {
            Self._printChanges()

            return color
                .edgesIgnoringSafeArea(.all)
                .overlay(
                    Text(color.description.capitalized)
                        .foregroundColor(.white)
                )
        }
    }
}

// MARK: - NavigationDemo5

struct NavigationDemo5: View {
    @State private var isShowingPurple = false
    @State private var isShowingPink = false
    @State private var isShowingOrange = false

    var body: some View {
        NavigationView { // This is deprecated.
            List {
                NavigationLink("Purple", isActive: $isShowingPurple) {
                    ColorDetail(color: .purple)
                }
                NavigationLink("Pink", isActive: $isShowingPink) {
                    ColorDetail(color: .pink)
                }
                NavigationLink("Orange", isActive: $isShowingOrange) {
                    ColorDetail(color: .orange)
                }
            }
        }
        #if os(iOS)
        .navigationViewStyle(.stack)
        #endif
    }

    struct ColorDetail: View {
        let color: Color

        var body: some View {
            Self._printChanges()

            return color
                .edgesIgnoringSafeArea(.all)
                .overlay(
                    Text(color.description.capitalized)
                        .foregroundColor(.white)
                )
        }
    }
}

// MARK: - NavigationSplitViewDemos

// 参考：https://developer.apple.com/documentation/swiftui/navigationsplitview

// MARK: - NavigationSplitViewDemo1

/// 演示 NavigationSplitView 的使用：Sidebar + Details View
///
/// 在 iPad 上
///     - 竖版时，默认显示 details 页面，sidebar 在抽屉页面中打开，左上角有一个打开抽屉的按钮。
///     - 横版时，sidebar 和 details 页面都可以显示出来，呈现左右两栏显示风格。
///
/// 在 iPhone 上:
///     默认显示 sidebar 页面，点击后，导航到 details 页面。
///
/// 注意：在 iPhone 上没法多选，点击单行就进行跳转了。(在 iPad 和 mac 中，可以通过 Shift 键进行范围内多选；或通过 Command 键添加任意个选项。)
struct NavigationSplitViewDemo1: View {
    @State private var employeeIds: Set<Employee.ID> = []
    @State private var model = DataModel()

    var body: some View {
        NavigationSplitView {
            List(model.employees, selection: $employeeIds) { employee in
                Text(employee.name)
            }
        } detail: {
            if !employeeIds.isEmpty {
                EmployeeDetails(for: employeeIds)
            } else {
                Text("Please select an employee.")
            }
        }
    }

    struct EmployeeDetails: View {
        let employees: [Employee]

        init(for ids: Set<Employee.ID>) {
            employees = DataModel().employees
                .filter { ids.contains($0.id) }
        }

        var body: some View {
            List(employees) { employee in
                Text(employee.name)
            }
        }
    }

    struct Employee: Identifiable {
        let id: Int
        let name: String
    }

    struct DataModel {
        let employees: [Employee] = [
            .init(id: 1, name: "张三"),
            .init(id: 2, name: "李四"),
            .init(id: 3, name: "王五"),
            .init(id: 4, name: "赵六"),
            .init(id: 5, name: "钱七"),
            .init(id: 6, name: "孙八"),
            .init(id: 7, name: "周九"),
            .init(id: 8, name: "吴十")
        ]
    }
}

// MARK: - NavigationSplitViewDemo2

/// 三列效果演示。
///
/// Majid: NavigationSplitView automatically wraps root views inside the sidebar, content, and detail columns into the NavigationStack view.
/// NavigationSplitView 会自动将侧边栏、内容栏和详细信息栏内的根视图封装到 NavigationStack 视图中。
///
/// 在 iPad 上：
///     - 竖版时：
///         - 默认显示 Detail 页面，左上角显示第一个抽屉按钮（这和两列时的效果一样的）
///         - 点击左上角的抽屉按钮，会显示 content 列中的内容（这和两列时是不一样的，因为两列时没有 content 列，就直接显示 sidebar 列中的页面了。然后顶部导航栏有个返回按钮，点击返回，左侧将会展开为两列显示：左侧列是 sidebar，右侧为 content 列。这两个列都是左侧悬浮抽屉风格显示的。
///
///     - 横版时：
///         - 默认显示 Content 和 Detail 页面，Content 页面左上角有一个“显示列”按钮，点击可以临时打开 Sidebar 页面，此时 Sidebar 和 Content 页面同时显示在一个模态框中，点击模态页面外部（即 Detail 页面）后，会回到最初的两栏显示（Content + Details）
///
/// ！！！关于在 iPhone 上的自动堆叠：
/// 核心原理就是将 sidebar,content, detail 自动堆叠在一起，前提：不是 EmptyView。
/// 比如，
///  - 不设置 departmentId，而设置 employeeIds：因为 details 有值，所以它可以渲染出来，
struct NavigationSplitViewDemo2: View {
    @State private var departmentId: Department.ID? = nil // Single selection.
    @State private var employeeIds: Set<Employee.ID> = [] // Multiple selection.
    @State private var model = DataModel()

    var body: some View {
        NavigationSplitView {
            // 经常测试观察下来，对于列表的 selection 好像起了自动导航的作用，

            // 👉🏻 在 iphone 上的逻辑是这样的:
            // 如果此处的 selection 为 nil（对于多选状况下，如果多选的集合为 nil 或为空也意味着没有选中），也就是说如果第一列选中了，则 NavigationSplitView 会自动向导航中压入随后的列（对于 sidebar 而言，随后的列就是 content 列了（如果指定了的话）），如果 List 的 selection 为 nil，则不会压入随后的列（也就是说如果没有选中，则会停留在该页）
            // 总结就是：
            // - List 的 selection 实际上担负着导航的功能相对应，如果有选中，则导航到随后的列中指定的页面。
            // 所以，
            // - 当 departmentId 设置为 nil 时，显示 sidebar
            // - 当 departmentId 不为 nil，且 employeeIds 有值时，显示 details 列
            // - 当 departmentId 为 nil，此时不论 employeeIds 有没有选中，都只会停留在 sidebar 列上。

            // 在 ipad 竖屏显示逻辑: 总是显示 detail 列，sidebar 和  content 列在左侧浮动的弹出层中显示。如果没有指定 content 列，则浮动层中只会显示 sidebar 列，如果同时指定了 sidebar 和 content 列，则浮动层中默认先显示 content 列，点击返回才会展开为两列 左侧为 sidebar 右侧为 content。
            // 在 iPad 横屏时，和竖屏原理大致相同，指示由于空间比较宽裕，默认显示 content 列 和 detail 列。
            List(model.departments, selection: $departmentId) { department in
                Text("""
                \(department.name)
                \(department.employees.count) employees
                """)
            }
            // 这里可以直接设置导航标题，因为它就处于 NavigationSplitView 中。
            .navigationTitle("Sidebar Column")
        }
        content: {
            if let department = model.department(id: departmentId) {
                List(selection: $employeeIds) {
                    ForEach(department.employees) { employee in
                        Text(employee.name + " #\(employee.id)")
                    }
                }
                // 这个列中的内容并没有套在 NavigationStack 中，但为什么也可以设置导航标题呢？这是因为当在 iphone 上显示时，该列的内容是堆叠到第一列中的，而第一列的根元素又是 NavigationSplitView。
                .navigationTitle("Content Column:\(department.name) Employees")
            } else {
                let _ = print("department not found")
                Text("Select a department")
                    .navigationTitle("Employees")
            }
        } detail: {
            if !employeeIds.isEmpty {
                EmployeeDetails(for: employeeIds)
            } else {
                Text("Select employees")
            }
        }
    }

    struct EmployeeDetails: View {
        let employees: [Employee]

        init(for ids: Set<Employee.ID>) {
            employees = DataModel().employees
                .filter { ids.contains($0.id) }
        }

        var body: some View {
            List(employees) { employee in
                Text("Detials: \(employee.name)#\(employee.id)")
            }
        }
    }

    struct Employee: Identifiable {
        let id: Int
        let name: String
    }

    struct Department: Identifiable {
        let id: Int
        let name: String
        let employees: [Employee]
    }

    struct DataModel {
        let employees: [Employee] = [
            .init(id: 1, name: "张三"),
            .init(id: 2, name: "李四"),
            .init(id: 3, name: "王五"),
            .init(id: 4, name: "赵六"),
            .init(id: 5, name: "钱七"),
            .init(id: 6, name: "孙八"),
            .init(id: 7, name: "周九"),
            .init(id: 8, name: "吴十")
        ]

        let departments: [Department] = [
            .init(id: 1, name: "研发部", employees: [
                .init(id: 1, name: "张三"),
                .init(id: 2, name: "李四"),
                .init(id: 3, name: "王五")
            ]),
            .init(id: 2, name: "销售部", employees: [
                .init(id: 4, name: "赵六"),
                .init(id: 5, name: "钱七"),
                .init(id: 6, name: "孙八")
            ]),
            .init(id: 3, name: "财务部", employees: [
                .init(id: 7, name: "周九"),
                .init(id: 8, name: "吴十")
            ])
        ]

        func department(id: Department.ID?) -> Department? {
            departments.first { $0.id == id }
        }
    }
}

/// 基于值的 NavigationLink 和基于选择的 List 配合的，三列导航视图演示。
///
///
///
/// https://swiftwithmajid.com/2022/10/18/mastering-navigationsplitview-in-swiftui/
struct NavigationSplitViewDemo3: View {
    @State private var selectedFolder: String?
    @State private var selectedItem: String?

    @State private var folders = [
        "All": [
            "Item1",
            "Item2"
        ],
        "Favorites": [
            "Item2"
        ]
    ]

    var body: some View {
        NavigationSplitView {
            // 使用基于 selection 的 List，配合下面基于 value 的 NavigationLink，一旦用户选择了某列表行，SwiftUI 会自动导航到 NavigationSplitView 随后的列中去显示。
            // NOTE: 在 iPhone 上看不出到底显示在哪一个列，因为iphone 比较窄，NavigationSplitView 会将后续的 content 或 detail 列的内容 push 到根导航堆栈。在 ipad 上就可以看的很明显。
            List(selection: $selectedFolder) {
                ForEach(Array(folders.keys.sorted()), id: \.self) { folder in
                    // 基于 value 的 NavigationLink
                    // NOTE：如果没有 NavigationLink 包裹，则相当于在当前页面中切换列表选择项，并不做导航跳转。（可以去掉包裹的 NavigationLink 试试）
                    // NOTE：如果这里指定了基于 value 的 NavigationLink 但是所在的 List 并不是可选择的，也是不可以跳转的。（去掉 List 的 selection 属性试试）
                    NavigationLink(value: folder) {
                        Text(verbatim: folder)
                    }
                }
            }
            .navigationTitle("Sidebar")
        } content: {
            if let selectedFolder {
                List(selection: $selectedItem) {
                    ForEach(folders[selectedFolder, default: []], id: \.self) { item in
                        // 基于 value 的 NavigationLink
                        NavigationLink(value: item) {
                            Text(verbatim: item)
                        }
                    }
                }
                .navigationTitle(selectedFolder)
            } else {
                Text("Choose a folder from the sidebar")
            }
        } detail: {
            /// Selection-based list （基于选择的列表）中的 NavigationLink 总是能正确地导航。除非你的 NavigationLink 不在基于选择的 List 中，或者在 list 中，但 List 不是基于选择的（设置了 selection 属性），在这种情况下，我们应该用 NavigationStack 封装内容视图，以提供额外的目标点 (使用 navigationDestination 修饰符）
            if let selectedItem {
                // 这里的 NavigationLink 并不能导航，如果想让其导航，需要使用 NavigationStack 将其包裹起来，并指定 navigationDestination(for:) 修饰符。
                // 见：https://swiftwithmajid.com/2022/10/18/mastering-navigationsplitview-in-swiftui/
                NavigationLink(value: selectedItem) {
                    Text(verbatim: selectedItem)
                        .navigationTitle(selectedItem)
                }
            } else {
                Text("Choose an item from the content")
            }
        }
    }
}

/// 虽然下面是基于 Value 的 NavigationLink，但是 List 并不是基于 selection 的，所以也不能跳转。
struct NavigationSplitViewDemo3_1: View {
    @State private var selectedFolder: String?
    @State private var selectedItem: String?

    @State private var folders = [
        "All": [
            "Item1",
            "Item2"
        ],
        "Favorites": [
            "Item2"
        ]
    ]

    var body: some View {
        NavigationSplitView {
            // 上一个例子中讲到，即便 List 是基于 selection 的，但是 list 内部并没有 NavigationLink 的话，也不能跳转，此时选择行只是在当前页面中切换选择行。
            //
            // 这里再演示另一种情况：虽然 List 内部有基于 Value 的 NavigationLink，但是 List 并不是基于 selection 的，所以也不能跳转。
            List {
                ForEach(Array(folders.keys.sorted()), id: \.self) { folder in
                    NavigationLink(value: folder) {
                        Text(verbatim: folder)
                    }
                }
            }
            .navigationTitle("Sidebar")
        } content: {
            if let selectedFolder {
                List(selection: $selectedItem) {
                    ForEach(folders[selectedFolder, default: []], id: \.self) { item in
                        // 基于 value 的 NavigationLink
                        NavigationLink(value: item) {
                            Text(verbatim: item)
                        }
                    }
                }
                .navigationTitle(selectedFolder)
            } else {
                Text("Choose a folder from the sidebar")
            }
        } detail: {
            if let selectedItem {
                NavigationLink(value: selectedItem) {
                    Text(verbatim: selectedItem)
                        .navigationTitle(selectedItem)
                }
            } else {
                Text("Choose an item from the content")
            }
        }
    }
}

struct NavigationSplitViewDemo3_2: View {
    @State private var selectedFolder: String?
    @State private var selectedItem: String?

    @State private var folders = [
        "All": [
            "Item1",
            "Item2"
        ],
        "Favorites": [
            "Item2"
        ]
    ]

    var body: some View {
        NavigationSplitView {
            List {
                ForEach(Array(folders.keys.sorted()), id: \.self) { folder in
                    // 本例中，我们换种方式，不适用基于 value 的 NavigationLink，而是换成下面的直接指定 Navigation 的目标页面的写法。
//                    NavigationLink(value: folder) {
//                        Text(verbatim: folder)
//                    }

                    // 搞很多层只是为了看看能否支持嵌套。
                    VStack {
                        VStack {
                            VStack {
                                // 这里不是基于 value 的 NavigationLink 了，而是直接指定了目标页面，**同时，我们将 List 中的 selection 也去掉**，此时 NavigationSplitView 也会在接下来的列中显示这个目标视图（Text("AAA"))，显然是替换了在 content 列中指定的内容。
                                NavigationLink {
                                    Text("AAA")
                                } label: {
                                    Text(verbatim: folder)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Sidebar")
        } content: {
            if let selectedFolder {
                List(selection: $selectedItem) {
                    ForEach(folders[selectedFolder, default: []], id: \.self) { item in
                        // 基于 value 的 NavigationLink
                        NavigationLink(value: item) {
                            Text(verbatim: item)
                        }
                    }
                }
                .navigationTitle(selectedFolder)
            } else {
                Text("Choose a folder from the sidebar")
            }
        } detail: {
            /// Selection-based list （基于选择的列表）中的 NavigationLink 总是能正确地导航。除非你的 NavigationLink 不在基于选择的 List 中，或者在 list 中，但 List 不是基于选择的（设置了 selection 属性），在这种情况下，我们应该用 NavigationStack 封装内容视图，以提供额外的目标点 (使用 navigationDestination 修饰符）
            if let selectedItem {
                NavigationLink(value: selectedItem) {
                    Text(verbatim: selectedItem)
                        .navigationTitle(selectedItem)
                }
            } else {
                Text("Choose an item from the content")
            }
        }
    }
}

/// 基于选择的列表并不是在分割视图的列中导航的唯一方法。您可以使用导航目的地视图修改器提供目的地点。在这种情况下，SwiftUI 将导航到带有 navigationDestination 视图修饰符的列旁边的特定视图。但请确保不要将带有 navigationDestination 视图修饰符的视图嵌入到 NavigationStack 中，因为在这种情况下，视图将被推送到当前的 NavigationStack 中。

/// https://swiftwithmajid.com/2022/10/18/mastering-navigationsplitview-in-swiftui/
struct NavigationSplitViewDemo4: View {
    var body: some View {
        NavigationSplitView {
            List {
                NavigationLink {
                    Text("InsightsFeatureView")
                } label: {
                    Label("insights", systemImage: "chart.xyaxis.line")
                }

                NavigationLink {
                    Text("SettingsFeatureView")
                } label: {
                    Label("settings", systemImage: "gear")
                }
            }
        } content: {
            Label("Use sidebar navigation", systemImage: "sidebar.left")
        } detail: {
            Label("Use sidebar navigation", systemImage: "sidebar.left")
        }
    }
}

// MARK: - Previews

// #Preview("NavigationDemo1") { NavigationDemo1() }
// #Preview("NavigationDemo2") { NavigationDemo2() }
// #Preview("NavigationDemo3") { NavigationDemo3() }
// #Preview("NavigationDemo4") { NavigationDemo4() }
// #Preview("NavigationDemo5") { NavigationDemo5() }

// #Preview("NavigationSplitViewDemo1") { NavigationSplitViewDemo1() }
// #Preview("NavigationSplitViewDemo2") { NavigationSplitViewDemo2() }
// #Preview("NavigationSplitViewDemo3") { NavigationSplitViewDemo3() }
// #Preview("NavigationSplitViewDemo3_1") { NavigationSplitViewDemo3_1() }
#Preview("NavigationSplitViewDemo3_2") { NavigationSplitViewDemo3_2() }
// #Preview("NavigationSplitViewDemo4") { NavigationSplitViewDemo4() }
