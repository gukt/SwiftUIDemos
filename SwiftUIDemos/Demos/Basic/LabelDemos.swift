//
//  LabelDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/24.
//

import SwiftUI

// MARK: - LabelStyleDemo1

struct LabelStyleDemo1: View {
    var body: some View {
        Label("Share", systemImage: "square.and.arrow.up")
            // 使用自定义的 VerticalLabelStyle。
            // 如果该实例经常使用，可以在 LabelStyle 上扩展一个 static 的变量指向 VerticalLabelStyle 实例。
            .labelStyle(VerticalLabelStyle())
    }

    /// 自定义的 LabelStyle： 纵向排列 （上面是 icon 下面是 title）
    struct VerticalLabelStyle: LabelStyle {
        func makeBody(configuration: Configuration) -> some View {
            // 我们可以自定义横向的样式变为竖向排列的。
            // 由于我们能够通过 configuration 独立获取到 icon View 和 title View
            // 所以我们就可以任意的在这里对样式进行自定义了，
            // 自定义 Label 样式的好处是：共享使用，不用多出重复定义。
            VStack(spacing: 8) {
                configuration.icon
                configuration.title
            }
        }
    }
}

// MARK: - LabelStyleDemo2

struct LabelStyleDemo2: View {
    var body: some View {
        Label("Share", systemImage: "square.and.arrow.up")
            .labelStyle(OutlinedLabelStyle())
    }

    /// 自定义的 LabelStyle： 给 label 加上 padding 和边框
    struct OutlinedLabelStyle: LabelStyle {
        func makeBody(configuration: Configuration) -> some View {
            Label(configuration)
                .padding()
                .overlay(RoundedRectangle(cornerRadius: 8)
                    .stroke(.blue, style: StrokeStyle(lineWidth: 4, dash: [10, 10]))
                )
        }
    }
}

// MARK: - LabelStyleDemo3

/// https://medium.com/macoclock/make-more-with-swiftuis-label-94ef56924a9d
struct LabelStyleDemo3: View {
    @ScaledMetric var size: CGFloat = 1

    var body: some View {
        NavigationView {
            List {
                Section {
                    Label("Airplane Mode", systemImage: "airplane")
                        .labelStyle(ColorfulIconLabelStyle(color: .orange, size: size))
                    Label("Wi-Fi", systemImage: "wifi")
                        .labelStyle(ColorfulIconLabelStyle(color: .blue, size: size))
                    Label("Bluetooth", systemImage: "airpodspro")
                        .labelStyle(ColorfulIconLabelStyle(color: .blue, size: size))
                    Label("Cellular", systemImage: "antenna.radiowaves.left.and.right")
                        .labelStyle(ColorfulIconLabelStyle(color: .green, size: size))
                    Label("Personal Hotspot", systemImage: "personalhotspot")
                        .labelStyle(ColorfulIconLabelStyle(color: .green, size: size))
                }

                Section {
                    Label("Notifications", systemImage: "app.badge")
                        .labelStyle(ColorfulIconLabelStyle(color: .red, size: size))
                    Label("Sounds & Haptics", systemImage: "speaker.wave.3.fill")
                        .labelStyle(ColorfulIconLabelStyle(color: .red, size: size))
                    Label("Do not disturb", systemImage: "moon.fill")
                        .labelStyle(ColorfulIconLabelStyle(color: .purple, size: size))
                    Label("Display time", systemImage: "hourglass")
                        .labelStyle(ColorfulIconLabelStyle(color: .purple, size: size))
                }
            }.listStyle(GroupedListStyle())
                .navigationTitle("Settings")
        }
    }

    struct ColorfulIconLabelStyle: LabelStyle {
        var color: Color
        var size: CGFloat

        func makeBody(configuration: Configuration) -> some View {
            Label {
                configuration.title
            } icon: {
                configuration.icon
                    .imageScale(.small)
                    .foregroundColor(.white)
                    .background(
                        RoundedRectangle(cornerRadius: 7 * size)
                            .frame(width: 28 * size, height: 28 * size)
                            .foregroundColor(color)
                    )
            }
        }
    }
}

// MARK: - LabelStyleDemo4

/// 改进，实际上 size 可以放到 ColorfulIconLabelStyle 里面去，如本例。
/// https://medium.com/macoclock/make-more-with-swiftuis-label-94ef56924a9d
struct LabelStyleDemo4: View {
    var body: some View {
        NavigationView {
            List {
                Section {
                    Label("Airplane Mode", systemImage: "airplane")
                        .labelStyle(ColorfulIconLabelStyle(color: .orange))
                    Label("Wi-Fi", systemImage: "wifi")
                        .labelStyle(ColorfulIconLabelStyle(color: .blue))
                    Label("Bluetooth", systemImage: "airpodspro")
                        .labelStyle(ColorfulIconLabelStyle(color: .blue))
                    Label("Cellular", systemImage: "antenna.radiowaves.left.and.right")
                        .labelStyle(ColorfulIconLabelStyle(color: .green))
                    Label("Personal Hotspot", systemImage: "personalhotspot")
                        .labelStyle(ColorfulIconLabelStyle(color: .green))
                }

                Section {
                    Label("Notifications", systemImage: "app.badge")
                        .labelStyle(ColorfulIconLabelStyle(color: .red))
                    Label("Sounds & Haptics", systemImage: "speaker.wave.3.fill")
                        .labelStyle(ColorfulIconLabelStyle(color: .red))
                    Label("Do not disturb", systemImage: "moon.fill")
                        .labelStyle(ColorfulIconLabelStyle(color: .purple))
                    Label("Display time", systemImage: "hourglass")
                        .labelStyle(ColorfulIconLabelStyle(color: .purple))
                }
            }.listStyle(GroupedListStyle())
                .navigationTitle("Settings")
        }
    }

    struct ColorfulIconLabelStyle: LabelStyle {
        var color: Color
        @ScaledMetric var size: CGFloat = 1

        func makeBody(configuration: Configuration) -> some View {
            Label {
                configuration.title
            } icon: {
                configuration.icon
                    .imageScale(.small)
                    .foregroundColor(.white)
                    .background(
                        RoundedRectangle(cornerRadius: 7 * size)
                            .frame(width: 28 * size, height: 28 * size)
                            .foregroundColor(color)
                    )
            }
        }
    }
}

// MARK: - LabelStyleDemo5

/// 自定义 LabelStyle 示例，让 icon 和 多行 title 垂直方向上居中显示。
///
/// 默认 Label 显示的 icon 和 title 垂直方向上是顶部对齐的，如果我们希望改为垂直方向上居中对齐，可以自定义 LabelStyle。
///
/// https://www.hackingwithswift.com/forums/swiftui/vertical-align-icon-of-label/3346
struct LabelStyleDemo5: View {
    var body: some View {
        List {
            Section {
                // 当 title 为多行文本时，icon 和 title 顶部对齐的。
                Label {
                    VStack {
                        Text("Foo")
                        Text("Bar")
                    }
                } icon: {
                    Image(systemName: "paperplane.fill")
                }

                // 我们可以通过自定义 LabelStyle 来让 icon 和 title 垂直方向上居中显示。
                // 我们看到已经达到了期望的目标，但是又带来新的问题，当这个应用了我们自定义 labelStyle 后就它失去了一些自动布局的特性，比如 List 中 icon 和 title 之间的间距需要我们自己去设定，且图标的颜色也要自己设定。
                Label {
                    VStack {
                        Text("Foo")
                        Text("Bar")
                    }
                } icon: {
                    Image(systemName: "paperplane.fill")
                }
                .labelStyle(CustomLabelStyle1())
            }

            Section {
                Label {
                    VStack {
                        Text("Foo")
                        Text("Bar")
                    }
                } icon: {
                    Image(systemName: "paperplane.fill")
                }
                .labelStyle(CustomLabelStyle2())

                Label {
                    VStack(alignment: .leading) {
                        Text("Foo (SwiftUI)")
                        Text("Bar")
                    }
                } icon: {
                    Image(systemName: "paperplane.fill")
                }
            }
        }
    }

    struct CustomLabelStyle1: LabelStyle {
        func makeBody(configuration: Configuration) -> some View {
            HStack {
                configuration.icon
                configuration.title
            }
        }
    }

    struct CustomLabelStyle2: LabelStyle {
//        @ScaledMetric var size: CGFloat = 1
        @Environment(\.dynamicTypeSize) var dynamicTypeSize

        // 这里虽然没有完全设定和系统动态调整的一致，但是已经足够了。明白大致这个原理。
        // TODO: 我是为了动态调整间距，肉眼看着调的，可能有问题，有空找找看 SwiftUI 如何实现 Label 的 icon 和 title 之间的动态间距的。
        var size: CGFloat {
            switch dynamicTypeSize {
                case .xSmall, .small, .medium: return 0.9
                case .xLarge: return 1.1
                case .xxLarge, .xxxLarge: return 1.2
                case .accessibility1, .accessibility2, .accessibility3, .accessibility4, .accessibility5: return 1.3
                default: return 2
            }
        }

        func makeBody(configuration: Configuration) -> some View {
            HStack(spacing: 16 * size) {
                configuration.icon
                    .frame(width: 28 * size, height: 28 * size)
                    .foregroundStyle(Color.accentColor)
                    .imageScale(.large)

                configuration.title
            }
        }
    }

    struct CustomLabelStyle3: LabelStyle {
        func makeBody(configuration: Configuration) -> some View {
            Label {
                configuration.title
            } icon: {
                configuration.icon
            }
            .alignmentGuide(.firstTextBaseline) {
                $0[VerticalAlignment.center]
            }
        }
    }
}

// MARK: - LabelDemo1

/// Label 的基本使用。
///
/// https://developer.apple.com/documentation/swiftui/label
struct LabelDemo1: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Label 是带标题和图标组成的 View
            Label("Lightning", systemImage: "sun.dust.fill")
            // 可通过 labelStyle modifier 设置 Label 的样式
            // 默认提供三种 styles: iconOnly, titleOnly, titleAndIcon（默认），
            // 我们也可以自定义自己的图标样式
            Label("Lightning", systemImage: "sun.dust.fill")
                .labelStyle(.iconOnly)
            Label("Lightning", systemImage: "bolt.fill")
                .labelStyle(.titleOnly)

            // 可以在外部同时设置一组 Label 的 style
            VStack(alignment: .leading) {
                Label("Rain", systemImage: "cloud.rain")
                Label("Snow", systemImage: "snow")
                Label("Sun", systemImage: "sun.max")
            }
            .labelStyle(.titleAndIcon)

            //  并非一定要是标准的文本和图标，title 和 icon 都通过闭包提供自定义的 View
            Label {
                Text("Hello")
                    .font(.body)
                    .foregroundColor(.primary)
                Text("World")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            } icon: {
                Circle()
                    .fill(.gray)
                    .frame(width: 44, height: 44)
                    // 层叠不一定非要用 VStack，overlay 将会显示在被修饰 View 的上层，也可以起到层叠的作用
                    .overlay(Text("圆")).foregroundColor(.white)
            }
        }
    }
}

// #Preview { LabelStyleDemo1() }
// #Preview { LabelStyleDemo2() }
// #Preview { LabelStyleDemo3() }
// #Preview { LabelStyleDemo4() }
#Preview { LabelStyleDemo5() }

// #Preview { LabelDemo1() }
// #Preview { LabelDemo2() }

// #Preview { LabelDemo3() }
// #Preview { LabelDemo4() }
// #Preview { LabelDemo5() }
