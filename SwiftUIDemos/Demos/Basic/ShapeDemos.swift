//
//  ShapeDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/14.
//

import SwiftUI

// MARK: - ShapeDemo1: SwiftUI 内置提供了 5 种 Shapes； iOS 16 还提供了不规则圆角矩形

/// SwiftUI 内置提供了 5 种 Shapes； iOS 16 还提供了不规则圆角矩形
///
struct ShapeDemo1: View {
    var body: some View {
        VStack {
            Group {
                // 矩形
                Rectangle()
                // 圆角矩形
                RoundedRectangle(cornerRadius: 15)
                // 圆角指定为 0，则为矩形。
                // 如果显示矩形，建议使用 Rectangle，它具有更明确的语义
                RoundedRectangle(cornerRadius: 0)
                // 将圆角矩形的半径设置大于等于高度的一半，就成了 Capsule（又称：药丸型/胶囊型/足球场型）
                // 如果要显示胶囊型，建议使用更明确语义的 Capsule
                // NOTE：RoundedRectangle 半径设定太大也不能使其变为椭圆形
                RoundedRectangle(cornerRadius: 100)
                // 特例：宽高相等的，且 cornerRadius 大于等于高度一半，等效于 Circle
                // NOTE: 表示圆形有语义更明确的 Shape 类型：Circle
                RoundedRectangle(cornerRadius: 50, style: .continuous)
                    .frame(width: 75, height: 75)
            }
            .frame(width: 150, height: 75)

            // 圆形
            Circle().frame(width: 50, height: 50)
            
            Group {
                // 椭圆形
                Ellipse()
                    .fill(Color.blue)
                    .frame(width: 100, height: 50)

                // 宽高相等的椭圆形等同于 Circle
                Ellipse()
                    .fill(Color.blue)
                    .frame(width: 50, height: 50)
            }

            Group {
                // 胶囊形（足球场形）
                Capsule()
                    .fill(Color.green)
                    .frame(width: 100, height: 50)

                // 特例：宽高相等的胶囊型等同于 Circle
                Capsule()
                    // 如果没有 fill，默认被包裹在一个透明 View 里，
                    // 因此，外部设置的 foregroundColor 可以生效
                    // .fill(Color.green)
                    .frame(width: 50, height: 50)
            }
            .foregroundColor(.purple)
        }
    }
}

// MARK: - RoundedRectangleDemo1

/// RoundedRectangle 的第二个参数 style:RoundedCornerStyle 到底有什么不同？
///
/// TODO 没弄明白有什么不同，我试验下来感觉没什么两样的
struct RoundedRectangleDemo1: View {
    @State private var width: CGFloat = 50

    var body: some View {
        VStack {
            Group {
                RoundedRectangle(cornerRadius: 10, style: .circular)
                    .fill(.green)
                    .frame(width: 50, height: 25)

                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(.orange)
                    .frame(width: 50, height: 25)

                RoundedRectangle(cornerRadius: 10, style: .circular)
                    .fill(.green)
                    .frame(width: 100, height: 50)

                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(.orange)
                    .frame(width: 100, height: 50)

                RoundedRectangle(cornerRadius: 10, style: .circular)
                    .fill(.green)
                    .frame(width: 150, height: 75)

                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(.orange)
                    .frame(width: 150, height: 75)
            }

            ZStack {
                RoundedRectangle(cornerRadius: 15, style: .circular)
                    .fill(.green)
                    .frame(width: width/2, height: width)

                RoundedRectangle(cornerRadius: 15, style: .continuous)
                    .fill(.purple)
                    .frame(width: width/2, height: width)
            }

            Button {
                self.width += 10
            } label: {
                Text("Add 10")
            }

            Button {
                self.width -= 10
            } label: {
                Text("Plus 10")
            }
        }
    }
}

// MARK: - CircleAvatarDemo1

/// 示例：多种方式实现圆形头像效果
struct CircleAvatarDemo1: View {
    var body: some View {
        VStack {
            // 使用 clipShape 并指定 Circle 为参数，将图片按指定的 Shape（本例是 Circle）来剪切 View frame 实现圆形头像
            Image("turtle")
                .resizable()
                .scaledToFill()
                .frame(width: 100, height: 100)
                // 当然了，在 SwiftUI 内置提供的多种 Shape 很多虽然语义上不是 Circle，
                // 但通过圆角，宽高的特例尺寸的设置也都实际表现为 Circle，只是不建议那样做，因为语义上不明确没有 Circle 更直观
                .clipShape(Circle())

            Image("turtle")
                .resizable()
                .scaledToFill()
                .frame(width: 100, height: 100)
                // 通过将圆角半径设为大于等于 height/2 ，也可以实现圆形头像效果
                // 设置设置成超大，比如 infinity 也是可以的，任何超过 height/2 尺寸的数值都等效于 height/2
                .cornerRadius(.infinity)

            // 在 clipShape 里传入椭圆形，效果也是裁剪成圆形的，
            // 这是因为图片的 frame 是个正方形，如果我为长方形的话，就会裁剪为椭圆了
            Image("turtle")
                .resizable()
                .scaledToFill()
                .frame(width: 100, height: 100)
                .clipShape(Ellipse())

            Image("turtle")
                .resizable()
                .scaledToFill()
                // 这是因为图片的 frame 是个正方形，如果被裁剪的 View 的 frame 为长方形的话，就得到椭圆了
                .frame(width: 150, height: 100)
                .clipShape(Ellipse())
        }
    }
}

// MARK: - OutlinedCircleAvatarDemo

struct OutlinedCircleAvatarDemo: View {
    var body: some View {
        VStack {
            // 我们想在圆形图片外面套一个灰色的 Border，并且 Border 与图片之间空一点间隙
            Image("turtle")
                .resizable()
                .scaledToFill()
                .frame(width: 100, height: 100)
                // 到这里为止，会正常显示一个圆形图片
                .clipShape(Circle())
                // 于是我们很自然地想到，先使用 padding 设置 border 与图片之间的间隙，
                // 然后再使用 border modifier 套一个边框不就得了？
                // 但实际上没有得到预期的套在圆形图片外面的圆形的边框，得到的是一个正方形边框
                // 这是因为 border 修饰的是子 View 的 frame，而 frame 是矩形的。
                .padding(.all, 10)
                .border(.gray, width: 4)

            // 换个方式试试，先设置 border，最后再剪切
            // 我们想在圆形图片外面套一个灰色的 Border，并且 Border 与图片之间空一点间隙
            Image("turtle")
                .resizable()
                .scaledToFill()
                .frame(width: 100, height: 100)
                .padding(.all, 10)
                .border(.gray, width: 4)
                // 还是不行，离我们期望的效果大相径庭，想要知道原因，注释掉下面的 clipShape 看看到底为什么？
                .clipShape(Circle())

            // 要知道：border 并不是针对 View 的真正显示像素而言的，而是针对 frame 而言的
            // 所以，以上都得不到期望的效果，那要如何才能得到圆形边框呢？
            // 我们可以使用 overlay，这个相当于在子 View 的前面图层渲染一个挡在前面的任意 View，
            // 此例中，我们将使用 Circle 这个 Shape 在图片的前面绘制一个 outline 边框，
            Image("turtle")
                .resizable()
                .scaledToFill()
                .frame(width: 100, height: 100)
                .clipShape(Circle())
                // 图形和外边框之间加一点边距
                .padding(.all, 4)
                // 用 overlay 中提供的 View 显示在子 View 的前面，
                // 我们这里使用了一个带 4 点宽度笔划画出来的 Circle
                .overlay(
                    // 因为 stroke 的第一个参数是 ShapeStyle，因此它可以实现各种效果，比如使用渐变色
//                    Circle().stroke(.orange, lineWidth: 4)
                    Circle().stroke(
                        LinearGradient(colors: [.red, .blue, .green], startPoint: .leading, endPoint: .trailing),
                        lineWidth: 4
                    )
                )
        }
    }
}

// MARK: - QuaterCircleDemo

struct QuaterCircleDemo: View {
//    var body: some View {
//        Path { path in
//            let radius: CGFloat = 100
//            let startAngle: Angle = .zero
//            let endAngle: Angle = .degrees(90)
//
//            path.addArc(center: CGPoint(x: radius, y: radius),
//                        radius: radius,
//                        startAngle: startAngle,
//                        endAngle: endAngle,
//                        clockwise: false)
//        }
//        .fill(Color.red)
//    }

    var body: some View {
        Path { path in
            let radius: CGFloat = 100
            let startAngle: Angle = .degrees(0)
            let endAngle: Angle = .degrees(90)

            path.addArc(center: CGPoint(x: radius, y: radius),
                        radius: radius,
                        startAngle: startAngle,
                        endAngle: endAngle,
                        clockwise: false)
        }
        .fill(Color.red)
    }
}

// MARK: - Previews

struct ShapeDemos_Previews: PreviewProvider {
    static var previews: some View {
        ShapeDemo1().previewDisplayName("Shapes")
        RoundedRectangleDemo1().previewDisplayName("RoundedRectangleDemo1")
        CircleAvatarDemo1().previewDisplayName("CircleAvatarDemo1")
        OutlinedCircleAvatarDemo().previewDisplayName("OutlinedCircleAvatarDemo")
        QuaterCircleDemo().previewDisplayName("QuaterCircleDemo")
    }
}
