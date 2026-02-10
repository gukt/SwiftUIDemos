//
//  PickerDemosContentView.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/10.
//

import SwiftUI

// MARK: - Helpers

enum Flavor: String, CaseIterable, Identifiable {
    case chocolate, vanilla, strawberry
    var id: Self { self }
}

enum Topping: String, CaseIterable, Identifiable {
    case nuts, cookies, blueberries
    var id: Self { self }
}

extension Flavor {
    var suggestedTopping: Topping {
        switch self {
        case .chocolate: return .nuts
        case .vanilla: return .cookies
        case .strawberry: return .blueberries
        }
    }
}

// MARK: - PickerDemo1

/// 简单 Picker 示例。
///
/// Picker 用于在一组互斥的值中选择一个值。Picker 只能选择一个值，不能实现多选。
/// 构造一个 Picker，你需要指定：一个绑定值、一个 Label、以及 Picker 的内容（多个 View），该绑定值用于记录用户选择的值。
///
/// Picker 确切的显示外观取决于它们被使用在的上下文：
/// - 如果你将其放在 iOS 的 List 中，那么默认会将 Label 视图显示在 leading 处。
/// See also:
/// - https://developer.apple.com/documentation/swiftui/picker
struct PickerDemo1: View {
    @State private var selectedFlavor: Flavor = .chocolate
    @State private var suggestedTopping: Topping = .nuts

    var body: some View {
        VStack {
            // 默认显示为 “菜单” 风格，因为这里我们没有将 Picker 放在 List 中，
            // 而是作为 VStack 的子 View，所以我们看到 Label（Flavor）并没有显示。
            Picker("Flavor 1", selection: $selectedFlavor) {
                // 在每一个选项后面添加一个 tag 修饰符，用来指定可以和 binding 状态变量相匹配的值
                // 类似于 HTML 中的下拉菜单由标签文本和值两部分组成，
                // tag 类似于 Option 的 value 值，它接受的值必须是 Hashable 的
                Text("Chocolate").tag(Flavor.chocolate)
                Text("Vanilla").tag(Flavor.vanilla)
                Text("Strawberry").tag(Flavor.strawberry)
            }

            List {
                // 但是如果 Picker 出现在 List 中，会显示 Label，然后仍然是以 menu 方式显示，不同的是 List 中的 Picker 默认颜色为 secondary 颜色（前面显示在 VStack 中的 Picker 的颜色为 accentColor）。
                Picker("Flavor 2", selection: $selectedFlavor) {
                    Text("Chocolate").tag(Flavor.chocolate)
                    Text("Vanilla").tag(Flavor.vanilla)
                    Text("Strawberry").tag(Flavor.strawberry)
                }

                Picker("Flavor 3", selection: $selectedFlavor) {
                    // ForEach 使用每个选项的 自动将标签分配给选择视图 id。
                    // 这是可能的，因为 Flavor 符合 Identifiable 协议。
                    ForEach(Flavor.allCases) { flavor in
                        Text(flavor.rawValue.capitalized) // <- 相当于自动添加了  .tag(flavor)
                    }
                }

                Section {
                    Picker("Flavor", selection: $suggestedTopping) {
                        ForEach(Flavor.allCases) { flavor in
                            Text(flavor.rawValue.capitalized)
                                // 这里由于 selection 的类型是 Topping 而不是 Favor，
                                // 所以我们需要自己加上 tag 了
                                .tag(flavor.suggestedTopping)
                        }
                    }
                    HStack {
                        Text("Suggested Topping")
                        Spacer()
                        Text(suggestedTopping.rawValue.capitalized)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
    }
}

// MARK: - PickerDemo2

/// 演示 Picker 的 selection 为 Optional 值，表示可以不选，并提供一个 Reset 按钮清除已选择的条目。
struct PickerDemo2: View {
    @State private var selectedFlavor: Flavor? = nil

    var body: some View {
        NavigationView {
            List {
                Picker("Flavor", selection: $selectedFlavor) {
                    ForEach(Flavor.allCases) { flavor in
                        Text(flavor.rawValue.capitalized)
                            .tag(Optional(flavor)) // <- 这里要使用 Optional 构建可空类型的 flavor
                    }
                }
                // 由于默认显示的菜单样式始终会选择一项，这里改为 inline 模式就能看出没有选择时的样子。
                .pickerStyle(.inline)

                Button("清除选择") {
                    selectedFlavor = nil
                }
            }
        }
    }
}

// MARK: - PickerDemo3

/// 我想实现一个可以多选的 Picker，但貌似 SwiftUI 并不支持。
struct PickerDemo3: View {
    @State private var multiSelection = ["Java", "Dart"]

    var body: some View {
        List {
            Picker("Languages", selection: $multiSelection) {
                ForEach(["Java", "Swift", "Dart"], id: \.self) { lang in
                    Text(lang).tag(lang)
                }
            }
            .pickerStyle(.inline)
        }
    }
}

// MARK: - PickerStyleDemo1

struct PickerStyleDemo1: View {
    @State private var selectedValue = 1

    /// 用以返回一个 Picker 实例
    var picker: some View {
        Picker("Technologies", selection: $selectedValue) {
            Text("Java").tag(1)
            Text("Swift").tag(2)
            Text("TypeScript").tag(3)
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 默认选择器样式，基于选择器的上下文。 在 iOS 上默认会显示为 menu 样式
                picker.pickerStyle(.automatic)

                // 每个 Option 都与其他视图在当前容器中内联显示
                Section("pickerStyle: .inline") {
                    picker.pickerStyle(.inline)
                }
                
                // 显示为菜单，或者显示为嵌套在其他更大的菜单中的子菜单，当 options 超过 5 个时建议使用。
                Group {
                    Text("pickerStyle: .menu")
                    picker.pickerStyle(.menu)
                    Divider()
                }

                #if os(macOS)
                    // radioGroup 样式只在 macOS 上有效
                    Group {
                        Text("pickerStyle: .radioGroup")
                        picker.pickerStyle(.radioGroup)
                        Divider()
                    }
                #endif

                // 显示为 List 风格的导 Link 样式，
                // leading 位置显示 Picker 的 label，trailing 位置显示 option's tag
                NavigationStack {
                    Group {
                        Text("pickerStyle: .navigationLink")
                        picker.pickerStyle(.navigationLink)
                        Divider()
                    }
                }

                // 显示为分段的类似于 Tag 的样式
                Group {
                    Text("pickerStyle: .segmented")
                    picker.pickerStyle(.segmented)
                    Divider()
                }

                // 显示为滚动轮样式
                Group {
                    Text("pickerStyle: .wheel")
                    picker.pickerStyle(.wheel)
                    Divider()
                }
            }
            .padding()
        }
    }
}

// MARK: - PickerStyleDemo2

/// 演示List 中设置不同风格的 List 会如何显示。
struct PickerStyleDemo2: View {
    @State private var selectedFlavor = Flavor.chocolate

    var body: some View {
        List {
            // 默认风格：左边显示 Label，右边显示为菜单风格（但是文字默认为灰色的）
            Picker("Flavor (automatic style)", selection: $selectedFlavor) {
                ForEach(Flavor.allCases) { flavor in
                    Text(flavor.rawValue.capitalized).tag(flavor)
                }
            }
            .pickerStyle(.automatic) // <- Default

            // inline 风格会比较特别，它会单独以一个 Section 显示。
            Picker("Flavor (inline style)", selection: $selectedFlavor) {
                ForEach(Flavor.allCases) { flavor in
                    Text(flavor.rawValue.capitalized)
                }
            }
            .pickerStyle(.inline)

            // 和默认风格有点不一样，它的菜单文字显示为蓝色的。
            Picker("Flavor (menu style)", selection: $selectedFlavor) {
                ForEach(Flavor.allCases) { flavor in
                    Text(flavor.rawValue.capitalized)
                }
            }
            .pickerStyle(.menu)

            Picker("Flavor (segmented style)", selection: $selectedFlavor) {
                ForEach(Flavor.allCases) { flavor in
                    Text(flavor.rawValue.capitalized)
                }
            }
            .pickerStyle(.segmented)

            Picker("Flavor (wheel style)", selection: $selectedFlavor) {
                ForEach(Flavor.allCases) { flavor in
                    Text(flavor.rawValue.capitalized)
                }
            }
            .pickerStyle(.wheel)
        }
    }
}

// MARK: - DatePickerDemo1

struct DatePickerDemo1: View {
    @State private var date = Date()

    let dateRange: ClosedRange<Date> = {
        let calendar = Calendar.current
        let startComponents = DateComponents(year: 2021, month: 1, day: 1)
        let endComponents = DateComponents(year: 2021, month: 12, day: 31, hour: 23, minute: 59, second: 59)
        return calendar.date(from: startComponents)!
            ...
            calendar.date(from: endComponents)!
    }()

    var body: some View {
        VStack {
            // 显示在顶部，但是在安全区内部
            DatePicker(
                "Start Date",
                selection: $date,
                displayedComponents: [.date]
            )

            List {
                DatePicker(
                    "Start Date",
                    selection: $date,
                    // 仅显示日期
                    displayedComponents: [.date]
                )

                DatePicker(
                    "Start Date",
                    selection: $date,
                    in: dateRange,
                    // 显示日期和时间
                    displayedComponents: [.date, .hourAndMinute]
                )
            }
        }
    }
}

// MARK: - DatePickerStyleDemo1

struct DatePickerStyleDemo1: View {
    @State private var date = Date()

    var body: some View {
        VStack {
            DatePicker(
                "Start Date",
                selection: $date,
                displayedComponents: [.date, .hourAndMinute]
            )
            .datePickerStyle(.automatic)

            DatePicker(
                "Start Date",
                selection: $date,
                displayedComponents: [.date, .hourAndMinute]
            )
            .datePickerStyle(.compact)

            DatePicker(
                "Start Date",
                selection: $date,
                displayedComponents: [.date, .hourAndMinute]
            )
            .datePickerStyle(.graphical)

            DatePicker(
                "Start",
                selection: $date,
                displayedComponents: [.date, .hourAndMinute]
            )
            .datePickerStyle(.wheel)
        }
        .padding(.horizontal)
    }
}

// MARK: - Previews

struct PickerDemos_Previews: PreviewProvider {
    static var previews: some View {
        PickerDemo1().previewDisplayName("PickerDemo1")
        PickerDemo2().previewDisplayName("PickerDemo2")
        PickerDemo3().previewDisplayName("PickerDemo3")

        PickerStyleDemo1().previewDisplayName("PickerStyleDemo1")
        PickerStyleDemo2().previewDisplayName("PickerStyleDemo2")

        DatePickerDemo1().previewDisplayName("DatePickerDemo1")
        DatePickerStyleDemo1().previewDisplayName("DatePickerStyleDemo1")
    }
}
