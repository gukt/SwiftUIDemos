//
//  MiscDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/9/17.
//

import SwiftUI

struct MiscDemo2: View {
    var body: some View {
        VStack(spacing: 20) {
            // Circular Rounded Corners
            Text("Hello World!!!!!!!!!!!!")
                .padding()
                .background(RoundedRectangle(cornerRadius: 10, style: .circular).fill(.blue))

            // Continuous Rounded Corners
            Text("Hello World!!!!!!!!!!!!")
                .padding()
                .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(.green))

            //            Text("Lorem ipsum.")
            //                       .padding()
            //                       .background(Color.orange)
            //                       .cornerRadius(8)
            //                       .border(Color.black, width: 2, cornerRadius: 8)

            Text("Lorem ipsum.")
                .padding()
                .background(Color.orange)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .circular))
                .overlay(RoundedRectangle(cornerRadius: 8, style: .circular)
                    .stroke(Color.black, lineWidth: 2)
                )

            Text("Lorem ipsum.")
                .padding()
                .background(Color.orange)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(Color.black, lineWidth: 2)
                )
            // Placeholder
            Spacer()
        }
        .padding()
    }
}

struct MiscDemo3: View {
    var body: some View {
        VStack {
            Circle()
                .stroke(Color.black, lineWidth: 2)
                .frame(width: 44, height: 44)

            // 等效于 Circle
            Ellipse()
                .stroke(Color.black, lineWidth: 2)
                .frame(width: 44, height: 44)

            Ellipse()
                .stroke(Color.black, lineWidth: 2)
                .frame(width: 88, height: 44)

            // Shape 会占用最大的空间
            Rectangle()
                .foregroundColor(.blue)
                .ignoresSafeArea()

            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .fill(Color.green)
                .frame(height: 44)
                .overlay(Text("Sign up").bold())

            Capsule()
                .fill(Color.green)
                .frame(height: 44)
                .overlay(Text("Sign up").bold())
        }
    }
}

// MARK: - OffsetAndPaddingDemo1

struct OffsetAndPaddingDemo1: View {
    var body: some View {
        Rectangle()
            .frame(width: 100, height: 100)
            .offset(y: -50)
            .padding(.bottom, -50)
    }
}

// MARK: - BadgeDemo1

struct BadgeDemo1: View {
    var body: some View {
        ZStack(alignment: .topTrailing) {
            Button("Button with badge") {
                print("Button clicked")
            }
            .buttonStyle(.borderedProminent)

            Circle()
                .fill(.red)
                .frame(width: 20, height: 20)
                // 使用 offset 不会影响外部边框（ZStack View）的大小
                .offset(x: 10, y: -10)
        }
        .border(.green)
    }
}

// MARK: - BadgeDemo2

struct BadgeDemo2: View {
    var body: some View {
        ZStack(alignment: .topTrailing) {
            Button("Button with badge") {
                print("Button clicked")
            }
            .buttonStyle(.borderedProminent)

            Circle()
                .fill(.red)
                .frame(width: 20, height: 20)
            //                .offset(x: 10, y: -10)
        }
        .border(.green)
    }
}

struct DemoView1: View {
    @State private var isLoggedIn = true
    @State private var output: String = ""
    @State private var appearCount = 0

    struct WelcomeView: View {
        var body: some View {
            Text("Welcome View")
        }
    }

    struct LoginView: View {
        var body: some View {
            Text("Login View")
        }
    }

    var body: some View {
        NavigationView {
            VStack {
                // 使用组将多个视图收集到一个实例中，而不会影响这些视图的布局，就像 HStack、 VStack 或 Section 所做的那样。
                // 创建组后，应用于该组的任何修饰符都会影响该组的所有成员
                // 本例中，我们希望对三个 Text 都应用 headline 样式，所以我们可以将其放入一个组，
                // 然后在 Group 上应用的 modifier, 将会分别应用到 Group 内的每一个 View。
                Group {
                    Text("SwiftUI")
                    Text("Combine")
                    Text("Swift System")
                }
                .font(.title)

                // 添加一个 NavigationLink 点击跳转到下一页（随便是什么）
                NavigationLink(
                    destination: Text("Destination Page"),
                    label: {
                        Text("Next Page")
                    }
                )
                // Modifier 应用到组内的每个成员，而不是自身
                .font(.headline)
                Text("Flutter is also a good framework")

                // 在需要条件判断的场景中，根据条件显示不同的 View，但是每个 View 都有需要应用一些共同的 Modifier，
                // 此时就可以在 Group 内部应用条件判断语句。
                Group {
                    if isLoggedIn {
                        WelcomeView()
                    } else {
                        LoginView()
                    }
                }
                // TODO: 这里到底是作用于 Group 内部的每一个成员，还是作用于 Group 本身？测试下来的结果是：每次切换回来显示只累加了 1，但是要是按官网文档所说：The modifier applies to all members of the group — and not to the group itself. For example, if you apply onAppear(perform:) to the above group, it applies to all of the views produced by the if isLoggedIn conditional, and it executes every time isLoggedIn changes. 说的应该是 onAppear 作用的是 Group 内的每一个成员，而不是 Group 本身。 这里需要深入调研一下，搞清楚。
                // https://developer.apple.com/documentation/swiftui/group/
                .onAppear {
                    appearCount += 1
                    output = "Appearing \(appearCount)"
                }
                .font(.largeTitle)
                // 当前 View 在 NavigationView 中才生效
                .navigationBarTitle("Start")

                Button("Toggle Logged") {
                    isLoggedIn.toggle()
                }

                Spacer()
                Text(output)
            }
        }
    }
}

struct DemoView101: View {
    @State private var vibrateOnRing = false

    // 自定义 Toggle 风格
    struct ChecklistToggleStyle: ToggleStyle {
        func makeBody(configuration: Configuration) -> some View {
            HStack {
                configuration.label
                if configuration.isOn {
                    Text("ON")
                    Image(systemName: "checkmark")
                }
            }
        }
    }

    var body: some View {
        VStack {
            Toggle(isOn: $vibrateOnRing) {
                Text("Vibrate on Ring")
            }

            Toggle(isOn: $vibrateOnRing) {
                Text("Vibrate on Ring")
            }
            // 默认为 Switcher 风格，可以设置为按钮风格，
            // 按钮风格就像是选中 tag 那样，选中时，背景会显示圆角蓝色背景
            .toggleStyle(.button)

            Toggle(isOn: $vibrateOnRing) {
                Text("Vibrate on Ring")
            }.toggleStyle(ChecklistToggleStyle())

            Group {
                Toggle(isOn: $vibrateOnRing) {
                    Label("Flag", systemImage: "flag.fill")
                }
                Toggle(isOn: $vibrateOnRing) {
                    Label("Mute", systemImage: vibrateOnRing ? "speaker.slash.fill" : "speaker.fill")
                }
            }.toggleStyle(.button)
        }
        .padding()
    }
}

extension View {
    func addVerifiedBadge(_ isVerified: Bool) -> some View {
        ZStack(alignment: .topTrailing) {
            self

            if isVerified {
                Image(systemName: "checkmark.circle.fill")
                    .offset(x: 3, y: -3)
            }
        }
    }
}

struct DisclosureDemo1: View {
    struct ToggleStates {
        var oneIsOn: Bool = false
        var twoIsOn: Bool = true
    }

    @State private var toggleStates = ToggleStates()
    @State private var topExpanded: Bool = true

    var body: some View {
        DisclosureGroup("Items", isExpanded: $topExpanded) {
            Toggle("Toggle 1", isOn: $toggleStates.oneIsOn)
            Toggle("Toggle 2", isOn: $toggleStates.twoIsOn)
            DisclosureGroup("Sub-items") {
                Text("Sub-item 1")
            }
        }
    }
}

// TODO: ignoresSafeArea 和 edgesIgnoringSafeArea 到底有什么区别？
struct HideNavigationBarDemo1: View {
    @State private var isFullScreen = false

    var body: some View {
        NavigationView {
            VStack {
                ScrollView([.horizontal, .vertical]) {
                    Image("tesla")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .onTapGesture {
                            withAnimation {
                                isFullScreen.toggle()
                            }
                        }
                }
                .frame(width: .infinity, height: .infinity)
                .border(.green)
            }
            .border(.blue)
            .overlay(alignment: .bottom) {
                Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed ac nisl ut sapien lobortis iaculis. Donec quis velit vel nunc tincidunt aliquam. Donec eget augue vitae velit viverra aliquam. Donec sed dolor vitae sem ultricies pulvinar. Donec id dolor sit amet orci aliquam aliquet. Sed quis nunc in leo lacinia hendrerit. Aenean auctor, nisl eget imperdiet dignissim, felis libero ultricies lacus, a aliquam ipsum libero et dolor. Morbi quis neque eget nibh aliquet ultricies. Nam ultricies, est in aliquam luctus, nisl nisl hendrerit nunc, vel aliquet nisl felis id turpis. In hac habitasse platea dictumst. Nullam sit amet ultrices lectus. Nullam auctor, tortor quis ultricies luctus, nisl leo tempus libero, eget tincidunt nisl ipsum at justo.")
                    .lineLimit(5)
            }
            .ignoresSafeArea()
//            .edgesIgnoringSafeArea([.horizontal, .bottom])
            .toolbar {
                ToolbarItem {
                    Button("Delete", role: .destructive) {}
                }
                ToolbarItem {
                    Button("Edit") {}
                }
                
                ToolbarItem(placement: .bottomBar) {
                    Button("Share", systemImage: "share") {}
                }
            }
            .toolbar(isFullScreen ? .hidden : .visible, for: .navigationBar)
            .toolbar(isFullScreen ? .hidden : .visible, for: .bottomBar)
            .toolbarBackground(isFullScreen ? .hidden : .visible, for: .navigationBar)
//            .toolbarBackground(Color.red, for: .navigationBar)
            .navigationTitle("Discovery")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarHidden(isFullScreen)
        }
    }
}

// MARK: - Previews

// #Preview { BadgeDemo1() }
// #Preview { DisclosureDemo1() }
#Preview { HideNavigationBarDemo1() }
