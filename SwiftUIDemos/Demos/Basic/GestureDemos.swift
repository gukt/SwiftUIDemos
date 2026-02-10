//
//  GestureDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/12.
//

import SwiftUI

// MARK: GestureDemo1

/// 使用手势修饰符，为你的应用添加交互性。
///
/// 通过向视图添加手势修饰符来响应手势。您可以监听点击、拖动、捏合和其他标准手势。
/// 您还可以使用
/// simultaneously(with:)、
/// sequenced(before:) 或 exclusively(before:)
/// 修饰符从各个手势组成自定义手势，或者使用修饰符将手势与键盘修饰符组合起来。
///
/// 重要的：
/// - 当您需要按钮时，请使用 Button 实例而不是 Tap Gesture。因为按钮的好处有：
///     - 您可以使用任何视图作为按钮的标签。
///     - 按钮类型会自动提供用户期望按钮提供的许多标准行为，例如辅助功能标签和提示。
///
/// 手势 modifiers 处理用户输入事件（例如触摸）所需的所有逻辑，并识别这些事件何时与已知的手势模式（例如长按或旋转）匹配。识别模式时，SwiftUI 会运行一个回调，您可以使用该回调来更新视图的状态或执行操作。
///
/// https://developer.apple.com/documentation/swiftui/gestures
struct GestureDemo1: View {
    @State private var count = 0

    var body: some View {
        VStack {
            // 你可以在任何视图上通过添加手势修饰符来响应手势。
            // 文本本来是不响应点击的，但是加了 onTapGesture 手势，就会响应轻敲的响应。
            Text("Count: \(count)")
                .onTapGesture { // 识别到模式匹配时，SwiftUI 会运行一个回调，您可以使用该回调来更新视图的状态或执行操作。这里就是回调。
                    print("Text tapped.")
                    count += 1
                }

            Circle()
                .frame(width: 50, height: 50)
                // onTapGesture 可以指定 count 参数，使它们能够处理双击、三次点击和更多
                // count 参数表示点击多少次后才响应指定的手势，默认 1
                // 这里指定 count 为 2，表示只有双击才会响应手势，然后让 count + 1
                // 因为 Swift 中没有像 HTML 中那样的 onDouble* 的手势。用 count 更简单，只要你想，双击、三击指定一个数字即可。
                // https://www.hackingwithswift.com/books/ios-swiftui/how-to-use-gestures-in-swiftui
                .onTapGesture(count: 2) {
                    print("Double tapped!")
                    count += 1
                }

            // 如果你要处理长按，请使用 onLongPressGesture.
            Text("长按 0.5s")
                .onLongPressGesture { // 默认按住 0.5s 才算长按，在放开之前，该回调只会执行一次。
                    print("Long pressed!")
                    count += 1
                }

            // onLongPressGesture 还提供多个参数设定：
            /**
                 func onLongPressGesture(
                     minimumDuration: Double = 0.5,
                     maximumDistance: CGFloat = 10,
                     perform action: @escaping () -> Void,
                     onPressingChanged: ((Bool) -> Void)? = nil
                 ) -> some View
             */
            // minimumDuration：最短持续时间，以秒为单位。默认值为 0.5。该参数表示最少要按住多久才算长按。
            // maximumDistance 表示按住后手指允许移动的最大距离，默认为 10 点。
            // 总结下来就是：这两个参数一个从时间，一个从距离上定义了两个边界，如果按住时间少于 0.5s，或者按住后手指移动距离超过 10 个点，则长按手势的模式识别就会失败。
            Text("长按至少 2s")
                .onLongPressGesture(minimumDuration: 2) { // 这里指定了 minimumDuration 从默认的 0.5s 改为 2s，表示只有按住 2s 后才算长按。
                    print("Long pressed!")
                    count += 1
                }

            Text("Hello 2")
                .onLongPressGesture(maximumDistance: 20) { // maximumDistance：最大距离，以点为单位。默认值为 10。该参数表示手指移动的最大距离，如果超过这个距离，就不算长按了。因为这里使用的 minimumDuration 是 默认的 0.5，也就是说，在 0.5s 内，如果你按下并且手滑动距离超出了指定的 20 个点就不算长按了。
                    count += 1
                }

            Text("指定长按的第二个闭包：onPressingChanged")
                // 对于 onLongPressGesture 来说，除了可以指定第一个 action 闭包， 还可以指定 onPressingChanged 闭包，
                // 该闭包表示：当 “手势的按压状态” 发生变化时要运行的闭包，将当前状态作为参数传递。
                // 当手势按下时，此时会立即调用该闭包，并且传递过来的值为 true（表示手指正处于按下的状态）,
                // 此时是不知道长按手势是否会最终模式匹配到，但该闭包还是执行了，因为它只是为了通知状态已经发生了变化。
                // 所以，总结就是， onPressingChanged 闭包参数 true 只是表示手势的按压状态，并不是表示模式匹配成功。
                .onLongPressGesture(minimumDuration: 3) {
                    count += 1
                } onPressingChanged: { newValue in
                    // 由于指定了 minimumDuration 为 3s，当长按经过 3s 后，又会收到一个状态为 false 的通知，表示长按手势已经结束了。
                    // 如果我们按下并立即移动超过 10 点，也会立即收到 false，因为这个时候因为超过 maximumDistance 也不算长按了。
                    print("\n\(newValue)")
                }

            // 你可以先实例化一个 Gesture 实例，然后使用 gesture(_:) 修饰符将其应用于视图。
            // 这里将 count 设置为 2，让我们可以很明显地可以观察到是在第二次轻触时才执行的回调 action。
            let tap = TapGesture(count: 2)
                // Adds an action to perform when the gesture ends.
                // 添加一个当手势结束时执行的 action
                // 为什么是结束时呢？而不是只要碰到就触发呢？
                // 因为刚刚碰到时并不能判断出最终会匹配到何种手势，如果按住长时间不放，然后放掉，这种行为并不算是 Tap（轻触）
                // 对于 TapGesture 来说也只有 onEnded(action:) 修饰符，没有其他的。
                // 而对于上面用到的 onLongPressGesture 来说，它就没有 onEnded(action:) 修饰符可以用。因为他的 onPressingChanged 就可以用于处理状态变更（或手势结束）的情况了。
                .onEnded { _ in
                    print("View tapped!")
                    count += 1
                }
            Circle()
                .fill(Color.blue)
                .frame(width: 50, height: 50)
                // 这里用的是 gesture 修饰符接受传入的各种各样的 Gesture 实例，而不是使用 onTapGesture(perform:)
                // 对于更高级的手势，您应该将gesture() 修饰符与以下手势结构之一结合使用：
                // DragGesture、LongPressGesture、MagnificationGesture、RotationGesture和TapGesture。
                // 这些通常都有特殊的修饰符 onEnded()，onChanged()
                // 您可以使用它们在手势进行中（对于onChanged()）或完成（对于onEnded()）时采取行动。
                // 例如，我们可以将放大手势附加到视图，以便捏合和张开可以放大或缩小视图。
                // 这可以通过创建两个@State属性来存储缩放量，在scaleEffect() 修改器内使用它，
                // 然后在手势中设置这些值来完成，请见下一个例子。
                .gesture(tap)
        }
    }
}

// MARK: MagnificationGestureDemo1

/// 要是缩放手势（MagnificationGesture）的基本使用，并配合 scaleEffect 对视图进行缩放。
///
/// NOTE: 模拟器中按住 Option 键并拖动鼠标就可以支持缩放。
///
/// https://www.hackingwithswift.com/books/ios-swiftui/how-to-use-gestures-in-swiftui
struct MagnificationGestureDemo1: View {
    @State private var currentAmount = 0.0
    @State private var finalAmount = 1.0

    var body: some View {
        Image("tesla")
            .resizable()
            .scaledToFit()
            .scaleEffect(finalAmount + currentAmount)
            .gesture(
                // MagnificationGesture 是识别放大运动并跟踪放大量的手势。
                // Swift 默认只提供了 onTapGesture、onLongPressGesture，并没有提供 onMagnificationGesture，
                // 所以要使用 gesture 来指定 MagnificationGesture。
                // NOTE: MagnificationGesture 已废弃，见官网文档，使用 MagnifyGesture（iOS 17.0+)，
                MagnificationGesture()
                    // 只要缩放没结束，且一直 value 变更，该回调就会多次调用。
                    .onChanged { value in
                        print("MagnificationGesture onChanged: \(value)")
                        currentAmount = value - 1
                    }
                    // 手势结束时只调用一次，回调参数 value 表示本次缩放的最终值。
                    .onEnded { value in
                        print("MagnificationGesture onEnded: \(value)")
                        finalAmount += currentAmount
                        currentAmount = 0
                    }
            )
            .overlay {
                VStack {
                    Text("currentAmount: \(currentAmount)")
                    Text("finalAmount: \(finalAmount)")
                }
                .padding()
                .foregroundStyle(.white)
                .background(.black.opacity(0.75))
            }
    }
}

/// 本例中我们使用 @GestureState 结合 .updating 来获取手势的最新状态，也能达到和上面同样的效果。
struct MagnificationGestureDemo1_1: View {
    @State private var currentAmount = 0.0
    @State private var finalAmount = 1.0
    // NOTE：手势结束时，该值会被重置为最初值。主要用于接受手势不断变更的最新状态。
    @GestureState private var scale: CGFloat = 1.0

    var body: some View {
        ZStack {
            Color.black
            Image("tesla")
                .resizable()
                .scaledToFit()
                .scaleEffect(finalAmount + currentAmount)
                .gesture(MagnificationGesture()
                    .updating($scale) { currentState, gestureState, _ in
                        print("MagnificationGesture updating: \(currentState), \(gestureState)")
                        gestureState = currentState
                    }
                    // 上面的 currentState 每次都和这里的 amount 是相同的
                    .onChanged { amount in
                        print("MagnificationGesture onChanged: \(amount)")
                        currentAmount = amount - 1
                    }
                    .onEnded { value in
                        print("MagnificationGesture onEnded: \(value)")
                        finalAmount += currentAmount
                        currentAmount = 0
                    })
                .overlay {
                    VStack {
                        Text("CurrentAmount: \(currentAmount)")
                        Text("FinalAmount: \(finalAmount)")
                    }
                }
        }
        .ignoresSafeArea()
    }
}

// MARK: GestureDemo1_2

/// 手势冲突时，子视图默认获得优先权。
///
/// 当手势冲突时，事情开始变得更有趣——当您有两个或多个可能同时识别的手势时，
/// 例如，如果您将一个手势附加到视图，并将相同的手势附加到其父级。
///
/// https://www.hackingwithswift.com/books/ios-swiftui/how-to-use-gestures-in-swiftui
struct GestureDemo1_2: View {
    var body: some View {
        // 父级定义了一个轻触，父级的子元素上又定义了一个轻触手势，这时候就会发生冲突。
        // 在这种情况下，SwiftUI 将始终优先考虑孩子的手势，这意味着当您点击上面的文本视图时，您将看到“文本被点击”。
        // 但是，如果您想更改此设置，可以使用 highPriorityGesture() 修饰符强制触发父级的手势。请见下一个示例。
        VStack {
            Text("Hello, World!")
                .onTapGesture {
                    print("Text tapped")
                }
        }
        .onTapGesture {
            print("VStack tapped")
        }
    }
}

// MARK: GestureDemo1_3

/// 父子都定义了轻触手势，默认情况下，子视图的手势优先级更高。此例使用 highPriorityGesture() 修饰符强制触发父级的手势,子视图上的不触发。
/// https://www.hackingwithswift.com/books/ios-swiftui/how-to-use-gestures-in-swiftui
struct GestureDemo1_3: View {
    var body: some View {
        VStack {
            Text("Hello, World!")
                .onTapGesture {
                    print("Text tapped")
                }
        }
        // 或者，您可以使用修饰符 simultaneousGesture() 告诉 SwiftUI 您希望父手势和子手势同时触发，见下一个例子。
        .highPriorityGesture(
            TapGesture()
                .onEnded { _ in
                    print("VStack tapped")
                }
        )
    }
}

// MARK: GestureDemo1_4

/// 使用修饰符 simultaneousGesture()告诉 SwiftUI 您希望父手势和子手势同时触发
/// https://www.hackingwithswift.com/books/ios-swiftui/how-to-use-gestures-in-swiftui
struct GestureDemo1_4: View {
    var body: some View {
        VStack {
            Text("Hello, World!")
                .onTapGesture {
                    print("Text tapped")
                }
        }
        // simultaneousGesture 用以指定同时在父子视图都触发的手势。
        // 使用了 simultaneousGesture 后，表明这里的先触发后，然后再继续触发子视图中的 TapGesture
        .simultaneousGesture(
            TapGesture()
                .onEnded { _ in
                    print("VStack tapped")
                }
        )
    }
}

// MARK: GestureDemo1_5

/// SwiftUI 允许我们创建手势序列，其中一个手势只有在另一个手势首先成功时才会激活。这需要更多的思考，因为手势需要能够相互引用，因此您不能直接将它们附加到视图。
/// 下面是一个显示手势排序的示例，您可以在其中拖动一个圆圈，但前提是先长按它.
///
/// https://www.hackingwithswift.com/books/ios-swiftui/how-to-use-gestures-in-swiftui
struct GestureDemo1_5: View {
    // how far the circle has been dragged
    @State private var offset = CGSize.zero

    // whether it is currently being dragged or not
    @State private var isDragging = false

    var body: some View {
        // 要识别视图上的拖动手势，请创建和配置 DragGesture ，然后使用 gesture(_:including:) 修饰符将其添加到视图中。
        // 此处定义一个拖动手势以更新 offset，并且当拖动结束时将 isDragging 设为 false， offset 设为 0（回到原来的位置）。
        // a drag gesture that updates offset and isDragging as it moves around
        let dragGesture = DragGesture()
            .onChanged { value in
                offset = value.translation
            }
            // 同样是 onEnded 这个名称，应用在不同的手势上触发的时点是不同的。
            // 对于拖动来说，onEnded 就是松开手指，意味着不再拖动了，此时表示拖动结束。
            // 对于长按来说，当识别成功后就是 onEnded（默认按住不放，并且移动距离少于 10 点就会成功，当然了你也可以修改 minimumDuration 和 maxDistance 值以更改默认值）
            .onEnded { _ in
                withAnimation {
                    offset = .zero
                    isDragging = false
                }
            }

        // 定义一个长按手势，当长按结束后（也就是长按被成功触发后），设置 isDragging 为 true，表示可以进行拖动了。
        // a long press gesture that enables isDragging
        let pressGesture = LongPressGesture()
            .onEnded { _ in
                withAnimation {
                    isDragging = true
                }
            }

        // 将长按和拖动手势组合在一起，组合的规则是先长按、再拖动。
        // 然后在需要识别手势的视图上，通过 gesture 将这个组合的手势添加到视图中。
        // a combined gesture that forces the user to long press then drag
        let combined = pressGesture.sequenced(before: dragGesture)

        // a 64x64 circle that scales up when it's dragged, sets its offset to whatever we had back from the drag gesture, and uses our combined gesture
        Circle()
            .fill(.red)
            .frame(width: 64, height: 64)
            // 当拖动时，先放大 1.5 倍
            // 由于设置 isDragging 是在 withAnimation 中设置的，所以放大是有动画过渡的。
            .scaleEffect(isDragging ? 1.5 : 1)
            // 通过 offset 来设置拖动偏移。
            .offset(offset)
            .gesture(combined)
    }
}

// MARK: GestureDemo1_5_1

/// 这是我对 GestureDemo1_5 的小的修改验证，
/// 我把长按换成轻触，希望一接触就能移动，拖动松开后再回到原来位置。
///
/// 实际验证结果是不行，因为轻触手势的特点是：按下后立即要松开，如果不松开一直按着是不能被识别为轻触手势的，如果轻触手势不能被识别，那也就意味着组合手势后面是不会运行的。换句话说，就是不能拖动。
///
/// 要想实现类似轻触后不动立即可以拖动，可以尝试设置 onLongPressGesture 的 minimumDuration 为短一点。下一个示例中演示。
struct GestureDemo1_5_1: View {
    @State private var offset = CGSize.zero
    @State private var isDragging = false

    var body: some View {
        let dragGesture = DragGesture()
            .onChanged { value in
                offset = value.translation
            }
            .onEnded { _ in
                withAnimation {
                    offset = .zero
                    isDragging = false
                }
            }

        let tapGesture = TapGesture()
            .onEnded { _ in
                withAnimation {
                    isDragging = true
                }
            }

        let combined = tapGesture.sequenced(before: dragGesture)

        Circle()
            .fill(.red)
            .frame(width: 64, height: 64)
            .scaleEffect(isDragging ? 1.5 : 1)
            .offset(offset)
            .gesture(combined)
    }
}

// MARK: GestureDemo1_5_2

/// 解决上一个例子中使用 TapGesture 不能组合 DragGesture 的问题。
///
/// 实测可行，只要设置 minimumDuration 为短一点即可实现一按下就可以立即拖动，而不是非要等识别长按手势的默认的 0.5s 后。
struct GestureDemo1_5_2: View {
    @State private var offset = CGSize.zero
    @State private var isDragging = false

    var body: some View {
        let dragGesture = DragGesture()
            .onChanged { value in
                offset = value.translation
            }
            .onEnded { _ in
                withAnimation {
                    offset = .zero
                    isDragging = false
                }
            }

        // 这里设置 minimumDuration 为 0.1 秒（默认 0.5），为的是一按下就可以拖动。
        let pressGesture = LongPressGesture(minimumDuration: 0.1)
            .onEnded { _ in
                withAnimation {
                    isDragging = true
                }
            }

        let combined = pressGesture.sequenced(before: dragGesture)

        Circle()
            .fill(.red)
            .frame(width: 64, height: 64)
            .scaleEffect(isDragging ? 1.5 : 1)
            .offset(offset)
            .gesture(combined)
    }
}

// MARK: GestureDemo2

/// Update transient UI state (更新短暂的 UI 状态）
///
/// 手势修饰符提供三种接收更新的方式：
/// - updating(_:body:)
/// - onChanged(_:)
/// - onEnded(_:)
///
/// https://developer.apple.com/documentation/swiftui/adding-interactivity-with-gestures
struct GestureDemo2: View {
    @GestureState private var isDetectingLongPress = false

    var body: some View {
        /// 要识别视图上的长按手势，请创建并配置 LongPressGesture 手势，然后使用 gesture(_:including:）修饰符将其添加到视图中。
        /// 这里定义了一个长按手势，当长按时，通过 updating 的更新回调设置 isDetectingLongPress 的值。
        let press = LongPressGesture(minimumDuration: 1)
            /// 要在手势发生变化时更新视图，可为视图添加一个 GestureState 属性，并在 updating(_:body:) 回调中进行更新。
            ///
            /// body 的签名如下：
            ///  ``
            ///     func updating<State>(
            ///            _ state: GestureState<State>,
            ///            body: @escaping (Self.Value, inout State, inout Transaction) -> Void
            ///        ) -> GestureStateGesture<Self, State>
            ///  ``
            /// body 参数说明：
            /// - 第一个参数：currentState，表示手势的已更新的状态值；
            /// - 第二个参数：gestureState, 手势的前一个状态值；
            /// - 第三个参数：transaction，手势的上下文。
            ///
            /// 第一个参数 currentState 的类型和第二个参数 gestureState 的类型是一样的。
            /// 第二个参数的类型从前面可知，和 updating 的第一个参数 state 的类型是一样的。
            ///
            /// 按着不动不放，该 updating 也只会执行一次。
            /// NOTE：当手势结束时，指定的 $isDetectingLongPress 会自动充值为初始值。这就是为什么我们一直按着不动，等到长按手势结束时会自动变为绿色的原因。
            .updating($isDetectingLongPress) { currentState, gestureState, _ in // SwiftUI 会在识别到手势以及手势值发生变化时立即调用更新回调。例如，SwiftUI 会在放大手势开始时调用更新回调，然后在放大值发生变化时再次调用更新回调。当用户结束或取消手势时，SwiftUI 不会调用更新回调。相反，手势状态属性会自动将其状态重置为初始值。
                print("currentState: \(currentState), gestureState: \(gestureState), isDetectingLongPress:\(isDetectingLongPress)")
                // TODO: 这里还是没理解为什么要这么做？
                // 如果没有这条语句，我们会发现 isDetectingLongPress 的值根本就没有改变（页面表现上是颜色不会变）
                // 如果有了该语句，给 gestureState 设置就能改变，说明 gestureState 的值是设置到 isDetectingLongPress 中，这里值得注意的是，isDetectingLongPress 是只读的，我们不能直接给该变量设置。所以要在这里更改其值。
                // 长按很长时间我们发现，这里只会调用一次，但是为什么最后颜色还是回复到绿色了呢？这就是前面说的，收拾状态属性会在手势结束或取消时将其状态重置为初始值。
                gestureState = currentState
            }

        return Circle()
            .fill(isDetectingLongPress ? Color.red : Color.green)
            .frame(width: 100, height: 100, alignment: .center)
            .gesture(press)
    }
}

/// 在手势期间，更新永久状态。
///
/// 要跟踪手势的变化，而这些变化不应在手势结束后重置，可使用 onChanged(_:) 回调。
/// 例如，要计算应用程序识别长按的次数，可添加 onChanged(_:) 回调并递增计数器。
///
/// updating body 回调中指定的状态变化，会在手势结束后自动恢复为默认值的，所以不适合那些需要在手势结束后不应该重置的状态，比如计数器计数值的累加，这时可以使用 onChanged(_:) 回调。
/// https://developer.apple.com/documentation/swiftui/adding-interactivity-with-gestures#Update-permanent-state-during-a-gesture
struct GestureDemo3: View {
    @GestureState private var isDetectingLongPress = false
    @State private var totalNumberOfTaps = 0

    var body: some View {
        // 通过打印我们看到 updating 和 onChanged 会同时调用,
        // 但是 onChanged 会在 updating 之后调用（跟书写顺序无关）。
        // 既然 updating 和 onChanged 同时发生，而且 onChanged 中也会得到最新值，那 updating 有什么用呢？
        // 原因就在于，我们不能在 onChanged 给 isDetectingLongPress 设值，因为它是只读的，而在 updating 中设置 第二个参数 gestureState 就会实际更改 isDetectingLongPress 的状态值。
        let press = LongPressGesture(minimumDuration: 1)
            .updating($isDetectingLongPress) { currentState, gestureState, _ in
                print("updating: \(currentState), gestureState: \(gestureState)")
                // 这里是影响 isDetectingLongPress，从而让颜色发生变化。
                gestureState = currentState
            }
            // 当手势值发生变更后调用指定的回调。
            .onChanged { newValue in
                print("onChanged: \(newValue)")
                self.totalNumberOfTaps += 1
            }
        return VStack {
            Text("\(totalNumberOfTaps)")
                .font(.largeTitle)

            Circle()
                .fill(isDetectingLongPress ? Color.red : Color.green)
                .frame(width: 100, height: 100, alignment: .center)
                .gesture(press)
        }
    }
}

/// 当手势结束时更新永久状态。
///
/// 要在手势结束时更新永久状态，请使用 onEnded(_:) 修饰符。
/// https://developer.apple.com/documentation/swiftui/adding-interactivity-with-gestures#Update-permanent-state-when-a-gesture-ends
struct GestureDemo4: View {
    @GestureState private var isDetectingLongPress = false
    @State private var totalNumberOfTaps = 0
    @State private var doneCounting = false

    var body: some View {
        let press = LongPressGesture(minimumDuration: 3)
            .updating($isDetectingLongPress) { currentState, gestureState, _ in
                print("updating: \(Date.now.formatted(.iso8601))")
                gestureState = currentState
            }.onChanged { _ in
                print("onChanged: \(Date.now.formatted(.iso8601))")
                self.totalNumberOfTaps += 1
            }
            // onEnded 是在手势结束时调用。
            // 对于 LongPressGesture 来说，长按超过 minimumDuration，且按下后没有移动超过 maxDistance （默认 10）指定的距离即为手势匹配成功，此时就是手势结束，调用 onEnded（通过打印日志中的时间可以看的很清楚）
            .onEnded { _ in
                print("onEnded: \(Date.now.formatted(.iso8601))")
                self.doneCounting = true
            }

        return VStack {
            Text("\(totalNumberOfTaps)")
                .font(.largeTitle)

            Circle()
                .fill(doneCounting ? Color.red : isDetectingLongPress ? Color.yellow : Color.green)
                .frame(width: 100, height: 100, alignment: .center)
                .gesture(doneCounting ? nil : press)
        }
    }
}

// MARK: - GestureDemo5

/// 将一个手势按顺序排列。
/// 当您对一个手势进行排序时，SwiftUI 会先识别第一个手势，然后再识别第二个手势。例如，要在用户拖动视图之前需要长按，你需要将拖动手势放在长按手势之后。
///
/// 为了更轻松地跟踪复杂状态，请使用枚举来捕获配置视图所需的所有状态。
/// 在以下示例中，存在三个重要状态：无交互 ( inactive)、长按过程中 ( pressing) 和拖动 ( dragging)。
///
/// 对比 GestureDemo1_5，那个示例也是实现长按拖动，不过那个的实现要简单易懂很多，这个比较复杂但能学到不少知识，还没深入体会到具体哪一个实现会更好？
/// https://developer.apple.com/documentation/swiftui/composing-swiftui-gestures#Model-sequenced-gesture-states
struct GestureDemo5: View {
    /// 表示拖动状态的枚举。
    enum DragState {
        case inactive // 无交互
        case pressing // 长按过程中
        case dragging(translation: CGSize) // 拖动中。

        var translation: CGSize {
            switch self {
                case .inactive, .pressing:
                    return .zero
                case .dragging(let translation):
                    return translation
            }
        }

        var isActive: Bool {
            switch self {
                case .inactive:
                    return false
                case .pressing, .dragging:
                    return true
            }
        }

        var isDragging: Bool {
            switch self {
                case .inactive, .pressing:
                    return false
                case .dragging:
                    return true
            }
        }
    }

    // @GestureState 可以是任何类型，并不是只能是之前例子中用到的 bool 类型。
    // 为了更轻松地跟踪复杂状态，请使用枚举来捕获配置视图所需的所有状态。
    @GestureState private var dragState = DragState.inactive
    @State private var viewState = CGSize.zero

    // 创建手势并更新 UI 状态
    // 当您对两个手势进行排序时，回调会捕获两个手势的状态。
    var body: some View {
        // 最小长按间隔时间，单位：秒。
        let minimumLongPressDuration = 0.5
        // 这是一个组合手势，先长按再拖动。
        let longPressDrag = LongPressGesture(minimumDuration: minimumLongPressDuration)
            .sequenced(before: DragGesture())
            .updating($dragState) { value, state, _ in
                // value 的类型是 SequenceGesture<LongPressGesture, DragGesture>.Value，表示手势（当前是一个组合手势）的当前状态。
                switch value {
                    // Long press begins.
                    // 长按开始。
                    case .first(true):
                        state = .pressing
                    // Long press confirmed, dragging may begin.
                    // 长按已确认，多动可能开始。
                    case .second(true, let drag):
                        state = .dragging(translation: drag?.translation ?? .zero)
                    // Dragging ended or the long press cancelled.
                    // 结束已拖动或长按已取消。
                    default:
                        state = .inactive
                }
            }
            .onEnded { value in
                guard case .second(true, let drag?) = value else { return }
                self.viewState.width += drag.translation.width
                self.viewState.height += drag.translation.height
            }

        return Circle()
            .fill(Color.blue)
            .overlay(dragState.isDragging ? Circle().stroke(Color.white, lineWidth: 2) : nil)
            .frame(width: 100, height: 100, alignment: .center)
            .offset(
                x: viewState.width + dragState.translation.width,
                y: viewState.height + dragState.translation.height
            )
            .animation(nil)
            .shadow(radius: dragState.isActive ? 8 : 0)
            .animation(.linear(duration: minimumLongPressDuration))
            .gesture(longPressDrag)
    }
}

// #Preview { GestureDemo1() }

#Preview { MagnificationGestureDemo1() }
// #Preview { GestureDemo1_1_1() }
// #Preview { GestureDemo1_2() }
// #Preview { GestureDemo1_3() }
// #Preview { GestureDemo1_4() }
// #Preview { GestureDemo1_5() }
// #Preview { GestureDemo1_5_1() }
// #Preview { GestureDemo1_5_2() }

// #Preview { GestureDemo2() }
// #Preview { GestureDemo3() }
// #Preview { GestureDemo4() }
// #Preview { GestureDemo5() }
