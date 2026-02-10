//
//  MajidAnimationTransitionDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/30.
//

import SwiftUI


// MARK: - TODO

/// - 为 transition.animation() 写一个 demo
/// - AnyTransition.modifier(active:identity:)
/// - AnyTransition.push(active:identity:)
/// - static let identity: AnyTransition

// MARK: - MajidAnimationTransitionDemo1

/// 自定义 Insertion/Removal 动画过渡效果。
///
/// 过渡分为 insertion 和 removal 两个阶段:
///
/// SwiftUI 默认提供了“淡出”（fade out) 效果的过渡，我们也可以自定义过渡效果以替换默认过渡效果。
/// 本例中，当条件为 false 时，Hidden Button 会被移除，但是移除时的过渡效果是逐步往指定的 “视图边缘”移动
///
/// https://swiftwithmajid.com/2019/06/26/animations-in-swiftui/
struct MajidAnimationTransitionDemo1: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            Toggle(isOn: $isButtonVisible.animation(.easeInOut(duration: 5))) {
                Text("Show/Hide button")
            }
            Spacer()
            if isButtonVisible {
                // SwiftUI 默认提供了“淡出”（fade out) 效果的过渡，我们也可以自定义过渡效果以替换默认过渡效果。
                // 本例中，当条件为 false 时，Hidden Button 会被移除，但是移除时的过渡效果是逐步往指定的 “视图边缘”移动
                Button(action: {}) {
                    Text("Hidden Button")
                }
                // 如果我们要替换默认的过渡效果，可以通过 transition 修改器指定
                // 我们可以使用 .move(edge: .trailing) 来定义一个将视图往某个边缘移动的动画过渡
                // 还有一个 offset 和 move 类似，offset 使用 x，y 值来定义移动的距离（通过 x，y 的正负值可以实现 move 过渡的 top/bottom/leading/trailing 的效果），不同点是 move 不用指定具体的移动距离，如果你需要指定具体的动画过渡移动距离，请使用 offset
                // 插入时：从 move 指定的 edge 将视图移到本来的位置；移除时：将该视图往 trailing edge 移动。
                // 此时，我们只应用了 move，所以我们会看到在动画结束前，该视图一直在移动，动画结束后立即消失，
                // 这是因为我们没有应用淡出过渡效果的原因，默认的淡出效果被我们自定义的 transition 覆盖掉了，
//                .transition(.move(edge: .trailing))

               
                // 查看文档可知 .opacity 应用于 insertion 和 removal 两个阶段
                // 插入时：淡入，移除时：淡出
//                .transition(.opacity)

                // Transition chian:
                // 我们可能想实现移动的同时有淡入淡出效果，于是我们写了如下的链式调用多个 .transition
                // 但实际上我们只观察到了 move 过渡效果，并没有看到淡入淡出过渡
                // 这是因为在视图层级结构中如果存在多级 transition 则只有最内层的生效。
//                .transition(.move(edge: .trailing))
//                .transition(.opacity)

                // Move & Opacity:
                // 如果我们想要在移动的同时有淡入淡出效果，SwiftUI 为我们提供了 combine 函数可以很方便的让我们指定多个 transition 的组合
                // 插入时：从 trailing edge 处淡入；移除时：往 trailing 位置移出同时淡出。
                // move - 插入时：从指定的边缘移入；移除时：往指定的边缘移出
                // opacity - “透明度” 过渡效果，在插入时从透明到不透明；在移除时，从不透明到透明
//                .transition(.move(edge: .trailing).combined(with: .opacity))

                // Slide:
                // 以上介绍的 move， opacity 等都是对称的，所谓对称就是插入和移除阶段过渡效果正好是相反的。
                // SwiftUI 内置了多种开箱即用的过渡效果，除了 opacity，move 外， 还有以下一些，具体请查看文档。
                // 插入时，从 leading 边缘开始移动，移除时，往 trailing 边缘方向移动
                // 和 .move 不同的是 .move 只作用于 removal 阶段；而 slide 作用于 insertion 和 removal 两个阶段。
//                .transition(.slide)

                // Scale:
                // 插入时，从看不见过渡到视图尺寸，移除时：从视图尺寸过渡到看不见
//                .transition(.scale)
                // 可以指定 scale 的参数：scale 和 anchor，以最大的尺寸是原视图尺寸的多少倍大小, anchor 用以控制缩放的基准锚点
//                .transition(.scale(scale: 2, anchor: .center))

                // Offset:
                // 插入时：从 offsetX 等于 20 的位置移到视图本来的位置；移除时：从该视图本身位置过渡到 offset x = 20 的位置
//                .transition(.offset(x: 20))

                // asymmetric (非对称过渡）
                // 前面我们知道，move 默认只用于视图移除阶段的过渡，我们也可以将其用在 insertion 阶段，
                // 比如：如果我们想插入时从 top 进入；移除时往 trailing 边缘移动怎么办呢？
                // 我们可以利用 asymmetric(insertion:removal:) 来指定,
                // asymmetric 表示“非对称的意思”，为什么这么命名呢？
                // 因为对于前面解释的 scale、opacity、scale、slide 等都是对称的过渡效果
                // 比如 opacity，进入是从 “完全透明到不透明”，那么移除时就是相反的效果（不透明到透明）
                // 对于 slide，进入时从 leading edge 进入，移除时是相反的，往 trailing edge 处移出。
                .transition(.asymmetric(
                    insertion: .move(edge: .top),
                    removal: .move(edge: .trailing)
                ))

                // 可以将常用的过渡效果定义到 AnyTransition 中，然后这里可以通过 AnyTransition 中的静态方法进行快捷调用
//                .transition(.moveAndFade(edge: .leading))
//                .transition(.moveAndFade())
            }
        }
    }
}

// MARK: - MajidAnimationTransitionDemo2

struct MajidAnimationTransitionDemo2: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            Toggle(isOn: $isButtonVisible.animation(.easeInOut(duration: 1))) {
                Text("Show/Hide button")
            }
            
            Spacer()

            if isButtonVisible {
                Button(action: {}) {
                    Text("Hidden Button")
                }
                // move：
                // 向视图的 trailing 边缘一直移动，最后一刻突然消失。
                // 这个过程是没有淡出效果的，默认是有的，但被我们下面使用的 transition 给覆盖掉了
                .transition(.move(edge: .trailing))
            }
        }
    }
}

// MARK: - MajidAnimationTransitionDemo3

struct MajidAnimationTransitionDemo3: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            Toggle(isOn: $isButtonVisible.animation(.easeInOut(duration: 1))) {
                Text("Show/Hide button")
            }
            
            Spacer()

            if isButtonVisible {
                Button(action: {}) {
                    Text("Hidden Button")
                }

                // 插入时：淡入，移除时：淡出
                // 查看文档可知，.opacity 应用于  insertion 和 removal 两个阶段
                .transition(.opacity)
            }
        }
    }
}


// MARK: - MajidAnimationTransitionDemo4

struct MajidAnimationTransitionDemo4: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            Toggle(isOn: $isButtonVisible.animation(.easeInOut(duration: 5))) {
                Text("Show/Hide button")
            }

            if isButtonVisible {
                Button(action: {}) {
                    Text("Hidden Button")
                }

                // Transition chian:
                // 我们可能想实现移动的同时有淡入淡出效果，于是我们写了如下的链式调用多个 .transition
                // 但实际上我们只观察到了 move 过渡效果，并没有看到淡入淡出过渡
                // ❗️这是因为：在视图层级结构中如果存在多级 transition 则只有最内层的生效。
                // move 的同时也有淡入淡出效果的例子请看下面的例子中介绍如何合并这两个操作
                .transition(.move(edge: .trailing))
                .transition(.opacity)
            }
        }
    }
}

// MARK: - MajidAnimationTransitionDemo5

struct MajidAnimationTransitionDemo5: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            Toggle(isOn: $isButtonVisible.animation(.easeInOut(duration: 3))) {
                Text("Show/Hide button")
            }
            
            Spacer()

            if isButtonVisible {
                Button(action: {}) {
                    Text("Hidden Button")
                }

                // 解决上一个例子中指出的问题。
                // Move & Opacity:
                // 如果我们想要在移动的同时有淡入淡出效果，SwiftUI 为我们提供了 combine 函数可以很方便的让我们指定多个 transition 的组合
                // 插入时：从 trailing edge 处淡入；移除时：往 trailing 位置移出同时淡出。
                // move - 插入时：从指定的边缘移入；移除时：往指定的边缘移出
                // opacity - “透明度” 过渡效果，在插入时从透明到不透明；在移除时，从不透明到透明
                .transition(.move(edge: .trailing).combined(with: .opacity))
            }
        }
    }
}

// MARK: - MajidAnimationTransitionDemo6

struct MajidAnimationTransitionDemo6: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            Toggle(isOn: $isButtonVisible.animation(.easeInOut(duration: 5))) {
                Text("Show/Hide button")
            }

            if isButtonVisible {
                Button(action: {}) {
                    Text("Hidden Button")
                }
                // Slide:
                // 以上介绍的 move， opacity 等都是对称的，
                // 所谓对称就是插入和移除阶段过渡效果正好是相反的。
                // SwiftUI 内置了多种开箱即用的过渡效果，除了 opacity，move 外， 还有以下一些，具体请查看文档。
                // 插入时，从 leading 边缘开始移动，移除时，往 trailing 边缘方向移动
                // 和 .move 不同的是 .move 只作用于 removal 阶段；而 slide 作用于 insertion 和 removal 两个阶段。
                .transition(.slide)
            }
        }
    }
}

// MARK: - MajidAnimationTransitionDemo7

struct MajidAnimationTransitionDemo7: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            Toggle(isOn: $isButtonVisible.animation(.easeInOut(duration: 5))) {
                Text("Show/Hide button")
            }

            if isButtonVisible {
                Button(action: {}) {
                    Text("Hidden Button")
                }
                // Scale: 插入时，从看不见过渡到视图尺寸，移除时：从视图尺寸过渡到看不见
//                .transition(.scale)
                
                // 可以指定 scale 的参数：scale 和 anchor，
                // scale 可以制定参数 scale 和 anchor：
                //  - scale: 以最大的尺寸是原视图尺寸的多少倍大小,
                //  - anchor: 用以控制缩放的基准锚点
                .transition(.scale(scale: 2, anchor: .center))
            }
        }
    }
}

// MARK: - MajidAnimationTransitionDemo8

struct MajidAnimationTransitionDemo8: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            Toggle(isOn: $isButtonVisible.animation(.easeInOut(duration: 5))) {
                Text("Show/Hide button")
            }

            if isButtonVisible {
                Button(action: {}) {
                    Text("Hidden Button")
                }
                // Offset: 插入时：从 offsetX 等于 20 的位置移到视图本来的位置；移除时：从该视图本身位置过渡到 offset x = 20 的位置
                .transition(.offset(x: 20))
            }
        }
    }
}

// MARK: - MajidAnimationTransitionDemo9

struct MajidAnimationTransitionDemo9: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            Toggle(isOn: $isButtonVisible.animation(.easeInOut(duration: 5))) {
                Text("Show/Hide button")
            }

            if isButtonVisible {
                Button(action: {}) {
                    Text("Hidden Button")
                }
                // asymmetric (非对称过渡）
                // 前面我们知道，move 默认只用于视图移除阶段的过渡，我们也可以将其用在 insertion 阶段，
                // 比如：如果我们想插入时从 top 进入；移除时往 trailing 边缘移动怎么办呢？
                // 我们可以利用 asymmetric(insertion:removal:) 来指定,
                // asymmetric 表示“非对称的意思”，为什么这么命名呢？
                // 因为对于前面解释的 scale、opacity、scale、slide 等都是对称的过渡效果
                // 比如 opacity，进入是从 “完全透明到不透明”，那么移除时就是相反的效果（不透明到透明）
                // 对于 slide，进入时从 leading edge 进入，移除时是相反的，往 trailing edge 处移出。
                .transition(.asymmetric(
                    insertion: .move(edge: .top),
                    removal: .move(edge: .trailing)
                ))
            }
        }
    }
}

// MARK: - MajidAnimationTransitionDemo10

/// 将常用的自定义过渡效果写到 AnyTransition 扩展上，便于调用
extension AnyTransition {
    static func moveAndScale(edge: Edge = .trailing) -> AnyTransition {
        .move(edge: .trailing).combined(with: .scale)
    }

    static func moveAndFade(edge: Edge = .trailing) -> AnyTransition {
        // asymmetric 用以提供复合转换，该转换对插入和删除使用不同的转换。
        .asymmetric(
            insertion: .move(edge: edge),
            removal: .opacity
        )
    }
}

struct MajidAnimationTransitionDemo10: View {
    @State private var isButtonVisible = true

    var body: some View {
        VStack {
            Toggle(isOn: $isButtonVisible.animation(.easeInOut(duration: 5))) {
                Text("Show/Hide button")
            }

            if isButtonVisible {
                Button(action: {}) {
                    Text("Hidden Button")
                }
                // 可以将常用的过渡效果定义到 AnyTransition 中，然后这里可以通过 AnyTransition 中的静态方法进行快捷调用
                .transition(.moveAndFade(edge: .leading))
                .transition(.moveAndFade())
            }
        }
    }
}


// MARK: - Previews

struct MajidAnimationTransitionDemos_Previews: PreviewProvider {
    static var previews: some View {
        MajidAnimationTransitionDemo1().previewDisplayName("demo1")
        MajidAnimationTransitionDemo2().previewDisplayName("demo2")
        MajidAnimationTransitionDemo3().previewDisplayName("demo3")
        MajidAnimationTransitionDemo4().previewDisplayName("demo4")
        MajidAnimationTransitionDemo5().previewDisplayName("demo5")
        MajidAnimationTransitionDemo6().previewDisplayName("demo6")
        MajidAnimationTransitionDemo7().previewDisplayName("demo7")
        MajidAnimationTransitionDemo8().previewDisplayName("demo8")
        MajidAnimationTransitionDemo9().previewDisplayName("demo9")
        MajidAnimationTransitionDemo10().previewDisplayName("demo10")
    }
}
