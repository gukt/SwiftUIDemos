//
//  AnimationDemo1.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/26.
//

import SwiftUI

// MARK: - SwiftUILabAnimationDemo1

// SwiftUI 中有两种类型的动画。显式和隐式。
// - 隐式动画是您使用修饰符指定的动画.animation()。每当视图上的可动画参数发生更改时，SwiftUI 就会从旧值动画到新值。一些可设置动画的参数包括大小、偏移、颜色、比例等。
// - 显式动画是用闭包指定的动画withAnimation { ... }。只有那些依赖于 withAnimation 闭包内更改的值的参数才会被动画化。
// https://swiftui-lab.com/swiftui-animations-part1/
struct SwiftUILabAnimationDemo1: View {
    // 用以控制 scale （缩放）大小
    @State private var half = false
    /// 用以控制透明度
    @State private var dim = false
    
    var body: some View {
        // 动画效果：点击图像后，图片将会缩小一半，并且透明度也会变为原来的一半。
        Image("tesla")
            // resizable 和 aspectRatio 是用来控制图片缩放和图片显示模式的。这么做是为了演示效果更好。
            .resizable()
            .aspectRatio(contentMode: .fit)
            .scaleEffect(half ? 0.5 : 1.0)
            .opacity(dim ? 0.2 : 1.0)
            // 如果使用 animation 仅提供 Animation 参数而没有提供 value 参数，则会抛出如下的警告
            // ⚠️ 'animation' was deprecated in iOS 15.0: Use withAnimation or animation(_:value:) instead.
            // 这可能是出于性能考虑，如果不提供具体的参数，SwiftUI 会将所有可动画参数都进行旧值到新值的动画过渡。
            // 去掉下面这行试试，或者将 animation 方法的第一个参数指定为 nil，将不会有动画过渡。
            .animation(.easeInOut(duration: 3.0))
            // 点击以后，变更 Image 视图依赖的两个状态值：dim 和 half
            .onTapGesture {
                self.dim.toggle()
                self.half.toggle()
            }
    }
}

// MARK: - SwiftUILabAnimationDemo2
// 隐式动画效果测试，只有当指定的 value 发生变更时才会触发动画
// 这里新手可能有个理解上的误解，认为本例中我们指定了 value 为 dim，所以只有依赖了 dim 的 opacity 会动画过渡
// 而依赖 half 的 scaleEffect modifier 并不过渡（这种理解是错误的），真正的理解是，当 dim 发生变更时，该视图的所有可动画元素都会动画显示
// https://swiftui-lab.com/swiftui-animations-part1/
struct SwiftUILabAnimationDemo2: View {
    @State private var half = false
    @State private var dim = false
    
    var body: some View {
        // 当点击图片时，尺寸和透明度都会动画过渡，这是因为尺寸和透明度都是可动画参数
        Image("tesla")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .scaleEffect(half ? 0.5 : 1.0)
            .opacity(dim ? 0.2 : 1.0)
            // 这里新手容易犯一个理解上的错误，我们明明在 animation 中指定了 value 为 dim，那么应该依赖 dim 的视图才会有动画过渡，而 scaleEffect 是依赖于 half 的，它为何也有动画呢？
            // 实际上是这样的，animation 说的是，一旦检测到 dim 有变化，那么整个视图的可动画参数都会进行动画过渡
            // 包含其内部所有的子 View， 而 scaleEffect 在 animation 的内部，所以 scale 的变化也是有动画效果的
            // 如果不想 scaleEffect 有动画过渡，可以使用 animation modifier 并将其第一个参数设置为 nil，由于不指定第二个 value 参数的 animation modifier 是已经被标注为 deprecated 的了，请看下一个例子中演示如何隐式禁止动画。
            .animation(.easeInOut, value: self.dim)
            .onTapGesture {
                self.dim.toggle()
                self.half.toggle()
            }
    }
}

// MARK: - SwiftUILabAnimationDemo3

struct SwiftUILabAnimationDemo3: View {
    @State private var half = false
    @State private var dim = false
    
    var body: some View {
        // 当点击图片时，尺寸会立即变为原来的一半（没有动画过渡），同时，透明度会动画过渡为原来的 20%
        Image("tesla")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .scaleEffect(half ? 0.5 : 1.0)
            // 禁止该视图执行动画过渡
            // 如果您需要禁用动画，您可以使用 .animation(nil).
            // 方案 1：https://developer.apple.com/forums/thread/688947?answerId=689069022#689069022
//            .animation(nil, value: UUID())
            // 方案 2：https://developer.apple.com/forums/thread/688947?answerId=711640022#711640022
            // 实际上，还有第三种方案，就是通过层级顺序的控制来达到控制哪个参数的变化需要动画
            // TRY：将 scaleEffect 移到 animation(_:value:) 的后面看看效果
            .transaction { transaction in
                transaction.animation = nil
            }
            .opacity(dim ? 0.2 : 1.0)
            .animation(.easeInOut, value: self.dim)
            .onTapGesture {
                self.dim.toggle()
                self.half.toggle()
            }
    }
}

// MARK: - SwiftUILabAnimationDemo4
// 使用 withAnimation 可以显示指定动画。
// 本例和 SwiftUILabAnimationDemo3 的效果一样，但更简洁，直观，易理解。
// 对比上例我们可以得出结论：隐式使用 animation modifier 会导致它包含的所有子 View 中的所有可动画参数都会进行动画过渡，除非你在下层手动禁止，这样不太方便，造成代码冗余且难以理解，而使用 withAnimation 我们可以很直观地知道，哪些参数的变更是需要动画过渡的。也不用在下层子 View 中添加很多的控制。另一方面，从性能上来说，隐式动画由于粒度比较粗，默认所有可动画的参数都会进行动画过渡，而使用 withAnimation，只有在闭包中出现的状态值发生变更时，依赖该状态值的 View 才会进行过渡。
struct SwiftUILabAnimationDemo4: View {
    @State private var half = false
    @State private var dim = false

    var body: some View {
        Image("tesla")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .scaleEffect(half ? 0.5 : 1.0)
            .opacity(dim ? 0.5 : 1.0)
            .onTapGesture {
                // 由于 half 的变更没有被包含在 withAnimation 的闭包中，所以 scale 的变化不会进行动画过渡
                self.half.toggle()
                withAnimation(.easeInOut(duration: 1.0)) {
                    // 由于 dim 是包含在 withAnimation 中的，所以 opacity 的变化是有动画效果的。
                    self.dim.toggle()
                }
            }
    }
}

// MARK: - SwiftUILabAnimationDemo5
// 这是对之前的例子的一个综合的例子。

struct SwiftUILabAnimationDemo5: View {
    @State private var half = false
    @State private var dim = false

    var body: some View {
        Form {
            Section("Opacity 和 size 变化都没有动画") {
                Image("tesla")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .scaleEffect(half ? 0.5 : 1.0)
                    .opacity(dim ? 0.5 : 1)
                    .onTapGesture {
                        half.toggle()
                        dim.toggle()
                    }
            }
            
            Section("对 opacity 和大小变化都进行动画过渡") {
                Image("tesla")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    // opacity 和 scale 都会根据状态数据更改而发生变化
                    // 这些变化可以使用动画过渡，而不是生硬的 “瞬间发生变化”
                    // 在需要动画过渡的 View 上使用 animation 修改器就可以隐式地让 SwiftUI 动画过渡这些值
                    // GPT: 在 SwiftUI 中，隐式动画是一种用于平滑过渡视图属性变化的机制。当视图的某些属性发生变化时，SwiftUI 会自动为这些变化应用动画效果，而无需显式编写动画代码。这使得实现简单的动画效果变得非常容易。
                    // GPT: 需要注意的是，隐式动画仅适用于遵循 Animatable 协议的属性。这意味着属性的类型必须是可动画的，如 CGFloat、Color、CGPoint 等。对于自定义类型，可以通过实现 Animatable 协议来使其具有可动画性。
                    // GPT: 此外，SwiftUI 还提供了显式动画的方式，使开发者能够更精细地控制动画过程。通过使用 withAnimation 闭包，可以手动指定要应用动画的代码块，并设置动画参数。
                    .opacity(dim ? 0.5 : 1)
                    .scaleEffect(half ? 0.5 : 1.0)
                    // 隐式动画。
                    // 为该 View 内部的所有 "可动画值（Animatable Parameter）" 应用指定的动画（.easeIntOut)
                    // 本例中的, 位于该 View 内部的子 View 的可动画值有 opacity 和 size
                    // NOTE: 在 iOS 15 中该方法已经被废弃：
                    // 'animation' was deprecated in iOS 15.0: Use withAnimation or animation(_:value:) instead.
                    // 如果你仍然想用 animation(_:) ，为消除 XCode 警告，可以指定 value 为 UUID()：
                    // .animation(.easeInOut, value: UUID())
                    // SwiftUI 之所以废弃 animation(_:) 而建议使用 animation(_:value:) 替代，我想可能的原因是 animation(_:) 是可以让子视图中所有可变化值都进行动画，这可能不利于性能和细粒度控制，使用 animation(_:value:) 可以让用户指定哪个 value 值需要应用什么变化，没有指定的就会应用动画过渡，这样有助于避免 CPU 资源的浪费，以及指向性更明确，代码更易读
                    // 在我们这种情况下，
                    
                    .animation(.easeInOut(duration: 1))
                    .onTapGesture {
                        half.toggle()
                        dim.toggle()
                    }
            }

            Section("仅对 opacity 进行动画过渡，大小变化没有动画") {
                // 调整 animation 所处在 View 中的层级结构，可控制哪些 View 应该动画，哪些不需要动画
                // 只用记住：animation 始终只作用于位于它内部的 View
                // 本例中，opacity 会有动画，而大小变化没有动画
                Image("tesla")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .opacity(dim ? 0.5 : 1)
                    // 跟上例相比，上移了一行
                    .animation(.easeInOut(duration: 1))
                    .scaleEffect(half ? 0.5 : 1.0)
                    .onTapGesture {
                        half.toggle()
                        dim.toggle()
                    }

                Image("tesla")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .opacity(dim ? 0.5 : 1)
                    .scaleEffect(half ? 0.5 : 1.0)
                    .onTapGesture {
                        // 仅对 opacity 应用动画，而 size 没有应用动画
                        half.toggle()
                        withAnimation {
                            dim.toggle()
                        }
                    }
            }
        }
    }
}

// MARK: - Notes

/// # 动画是如何工作的？
/// https://swiftui-lab.com/swiftui-animations-part1/
///
/// 所有动画的背后都有一个 Animatable，但主要还是 VectorArithmetic，它设计到插值。
/// 当我们在界面上看到某个动画发生时，实际上是 SwiftUI 在多次绘制这个 View，并且每次都会修改动画参数
/// 比如上面的例子中，scale 从 0.5 过渡到 1.0 时，动画框架会多次绘制该 View，直到最终 scale 的值变为 1
/// 这里值得注意的事：新手很容易将动画参数和状态变量搞混淆了，比如上面的 half 只是一个状态变量，由它导致一个可变化参数，比如 scaleEffect(1.0) 中的参数 1.0 是个 double 类型，这个参数才是可动画参数，而不是说 half 是可动画参数，half 只是状态变量，它的变化导致的事视图的重绘
/// Double 符合VectorArithmetic 协议


// MARK: - Previews

struct AnimationDemo1_Previews: PreviewProvider {
    static var previews: some View {
        SwiftUILabAnimationDemo1().previewDisplayName("demo1")
        SwiftUILabAnimationDemo2().previewDisplayName("demo2")
        SwiftUILabAnimationDemo3().previewDisplayName("demo3")
        SwiftUILabAnimationDemo4().previewDisplayName("demo4")
        SwiftUILabAnimationDemo5().previewDisplayName("demo5")
    }
}
