//
//  ImageDemosContentView.swift
//  AppSample
//
//  Created by ktgu on 2023/6/4.
//  Copyright © 2023 Apple. All rights reserved.
//

import SwiftUI

// MARK: - ImageDemo1

/// 如果一张图超大，大于屏幕宽高，在没有设置任何 modifier 的情况下，会占满整个屏幕（包括非安全区域）
struct ImageDemo1: View {
    var body: some View {
        Image("water-wheel")
    }
}

// MARK: - ImageDemo2

// 设置 "调整图像" 的模式，参数：
// 1. capInsets： 表示不调整（直接原样输出）的大小， 设置一下看看效果
// 2. resizingMode: 图像的“调整大小的”模式：拉伸 (stretch，默认) 和 平铺 (tile)
// 默认为拉伸，且仅显示在安全区域内（你可以看到顶部和底部是空白的），
// 如果是拉伸，一般显示的图片是变形的，因为图片尺寸极少正好和屏幕安全区域的宽高比相同。
struct ImageDemo2: View {
    var body: some View {
        Image("water-wheel")
            .resizable(capInsets: EdgeInsets(top: 50, leading: 100, bottom: 50, trailing: 100))
    }
}

// MARK: - ImageDemo3

/// 看看显示出的最终效果是不是和你预想的一样？
/// 1. Image 并不是显示在左上角，而是 Image 的中心点和屏幕的中心点重叠。
/// 2. 图片会超出 frame 限定的尺寸范围。
/// 3. frame 中设置的 alignment 是为了限定子 view 的，这里设置的 topLeading，表示：
/// frame 边框的 topLeading 点和 Image 的 topLeading 点重合，所以只能看到图片左上角的蓝天白云。
struct ImageDemo3: View {
    var body: some View {
        Image("water-wheel")
            .frame(width: 300, height: 400, alignment: .topLeading)
            .border(.blue)
    }
}

// MARK: - ImageDemo4

struct ImageDemo4: View {
    var body: some View {
        Image("water-wheel")
            // 要解决显示问题，需要使用两个 modifier
            // resizable - 告诉 Image view，需要调整图像以匹配视图大小。
            // 默认情况下，会对大的图像进行缩小；小的图像进行放大操作来缩放图像。
            .resizable()
            // contentMode 有两个模式：fit 和 fill
            // fit - 缩放图像以适应一个轴（此处是 X 轴铺满），另外一个轴上可能会留有空白。
            // fill - 填满整个视图（水平和垂直两个轴都缩放）
            // NOTE: 也可以使用等效的 scaledToFit modifier，另外还有 scaledToFill 等效于 aspectRatio(contentMode: .fill)
            .aspectRatio(contentMode: .fit)
            // 如果没有指定 alignment，则为居中对齐（图片的中心点位于 frame 的中心。
            .frame(width: 300, height: 400, alignment: .topLeading)
            .border(.blue)
    }
}

// MARK: - ImageDemo5

struct ImageDemo5: View {
    var body: some View {
        Image("water-wheel")
            .resizable()
            // 此处设置为 fill 模式，它会填满整个视图（水平和垂直两个轴）
            // 算法是：由于 Image 图片是横向的（宽 > 高），而 frame 设置的是竖向的（宽 < 高）
            // 所以在 fill 模式下，SwiftUI 知道要按高度缩放，那么水平方向上自然会超出 frame
            // 超出的部分，SwiftUI 并不自动裁剪，而是显示出来。我们可以添加 clipped 将超出 frame 的裁减掉
            .aspectRatio(contentMode: .fill)
            .frame(width: 300, height: 400, alignment: .topLeading)
            .border(.blue)
    }
}

// MARK: - ImageDemo6

struct ImageDemo6: View {
    var body: some View {
        Image("water-wheel")
            .resizable()
            .aspectRatio(contentMode: .fill)
            // 从显示效果来看，frame 内容填满了，图片也没有变现，符合我们的预期
            // 我们如何向要显示图片缩放后的中心位置的内容，只需要将 alignment 设置为 center（默认）
            // Try it: 将 alignment 改为 center，或直接将 alignment 去掉试试？
            .frame(width: 300, height: 400, alignment: .topLeading)
            .border(.blue)
            // 超出的部分，SwiftUI 并不自动裁剪，而是显示出来。
            // 我们可以添加 clipped 将超出 frame 的裁减掉
            .clipped()
    }
}

// MARK: - ImageDemo7

/// 将 resizingMode 设置为平铺。
struct ImageDemo7: View {
    var body: some View {
        Image(systemName: "heart")
            .resizable()
            .resizable(resizingMode: Image.ResizingMode.tile)
            .aspectRatio(contentMode: .fill)
            .frame(width: 300, height: 400, alignment: .topLeading)
            .border(.blue)
            .clipped()
            .foregroundColor(.red)
    }
}

// MARK: - ImageDemo8

/// 测试 scaledToFit 和 scaledToFill 的效果以及区别。
///
/// scaledToFit 的特点：
/// - 缩放后的图片保持宽高比。
/// - 内容不会超出 frame 边界，当 frame 的宽高比和图片宽高比不一致时，会留有空白。
/// - 留白可能会出现上图片的垂直方向上，也可能出现在水平方向上，取决于宽高比的情况对比，见示例中的效果。
///
/// scaledToFill 的特点：
/// - 缩放后的图片保持宽高比。
/// - 内容可能会超出边界，超出的部分可能出现在水平方向上，也可能出现在垂直方向上。
/// - 使用 scaledToFill 修改器的视图，往往还要紧接着使用 clip* 等修改器进行裁剪。
///
/// 共同的特点：都会保持宽高比。
struct ImageDemo8: View {
    var body: some View {
        VStack(spacing: 30) {
            // 垂直方向上留有空白
            Image("turtle")
                .resizable()
                .scaledToFit()
                .frame(width: 150, height: 150)
                .border(.red)

            // 垂直方向上留有空白
            Image("turtle")
                .resizable()
                .scaledToFit()
                .frame(width: 300, height: 150)
                .border(.red)

            // 左右超出
            Image("turtle")
                .resizable()
                .scaledToFill()
                .frame(width: 150, height: 150)
                .border(.red)

            // 垂直方向上超出
            Image("turtle")
                .resizable()
                .scaledToFill()
                .frame(width: 300, height: 150)
                .border(.red)
        }
    }
}

// MARK: - ImageDemo9

/// 使用 clipped 或 clipShape 对图片进行裁剪。
struct ImageDemo9: View {
    var body: some View {
        VStack {
            Image("turtle")
                .resizable()
                .scaledToFill()
                .frame(width: 150, height: 150)
                .border(.red)

            Image("turtle")
                .resizable()
                .scaledToFill()
                .frame(width: 150, height: 150)
                .clipped() // 裁掉超出边界的
                .border(.red)

            Image("turtle")
                .resizable()
                .scaledToFill()
                .frame(width: 150, height: 150)
                .clipShape(.circle) // 如果要裁剪特定的形状，使用 clipShape
                .border(.red)
        }
    }
}

// MARK: - ImageDemo10

/// 使用 clipShape 指定各种形状进行裁剪。
struct ImageDemo10: View {
    var body: some View {
        VStack(spacing: 20) {
            turtleImage
                .frame(width: 200, height: 100)
                .border(.red)

            turtleImage
                .frame(width: 200, height: 100)
                .clipShape(.capsule)

            turtleImage
                .frame(width: 200, height: 100)
                .clipShape(.circle)

            turtleImage
                .frame(width: 200, height: 100)
                .clipShape(.rect) // 等效于 clipped

            turtleImage
                .frame(width: 200, height: 100)
                .clipShape(.rect(cornerRadius: 16)) // 裁剪为圆角矩形

            turtleImage
                .frame(width: 200, height: 100)
                .clipShape(.rect)
        }
    }

    var turtleImage: some View {
        Image("turtle")
            .resizable()
            .scaledToFill()
    }
}

// MARK: - AsyncImageDemo1

/// 从网络加载图片并指定占位符
///
/// 使用随机不同分隔的渐变背景作为占位符会比传统图片加载统一使用系统样式的占位符，效果要好的多，
/// 灵感来自于 Unsplash 的效果。
///
/// TODO 如何从 Placeholder 到真实图片的切换之间有个过渡？
struct AsyncImageDemo1: View {
    var body: some View {
        VStack {
            AsyncImage(url: URL(string: "https://images.unsplash.com/photo-1518467166778-b88f373ffec7")) { image in
                image.resizable() // 填充
            } placeholder: {
                // 使用普通颜色占位符
                // Color.gray
                // 使用一个线性渐变背景占位符
                // LinearGradient(colors: [.red, .blue], startPoint: .leading, endPoint: .trailing)
                // 使用一个辐射渐变背景作为占位符
                RadialGradient(colors: [.green, .teal, .blue], center: UnitPoint.center, startRadius: 10, endRadius: 200)
                    .overlay(
                        ProgressView().foregroundColor(.white)
                    )
            }
            .frame(width: 300, height: 200)
            .clipShape(RoundedRectangle(cornerRadius: 10))

            AsyncImage(url: URL(string: "https://example.com/icon.png")) { phase in
                if let image = phase.image {
                    image // Displays the loaded image.
                } else if phase.error != nil {
                    // Indicates an error.
                    Color.red.overlay(Text("暂无图片").foregroundColor(.white))
                } else {
                    Color.blue // Acts as a placeholder.
                }
            }.frame(width: 300, height: 200)
        }
    }
}

// MARK: - ImageRenderingModeDemo1

/// 图片渲染模式示例
///
/// See also:
/// - https://daddycoding.com/2020/03/30/swiftui-rendering-mode/
/// - https://developer.apple.com/documentation/swiftui/image/templaterenderingmode
struct ImageRenderingModeDemo1: View {
    var body: some View {
        VStack {
            // Image 有两种渲染模式：
            // original - A mode that renders pixels of bitmap images as-is.这个模式也就是说：用图片的原有位图像素渲染，不管前景色设置为什么。
            // template - A mode that renders all non-transparent pixels as the foreground color，该模式将把图像的所有非透明部分变为一种颜色，默认是黑色，你可以通过 foregroundColor 来设置不同的前景色。
            Group {
                Image("tesla")
                    .resizable()
                    // 该模式下不受前景色的影响，按原图像素渲染。
                    .renderingMode(.original)

                Image("tesla")
                    .resizable()
                    .renderingMode(.template)
            }
            .frame(width: 200, height: 150)
            .border(.red, width: 4)
            .foregroundColor(.blue.opacity(0.5))

            Group {
                // https://developer.apple.com/documentation/swiftui/image/renderingmode(_:)
                Image(systemName: "person.crop.circle.badge.plus")

                Image(systemName: "person.crop.circle.badge.plus")
                    .renderingMode(.original)
                    .foregroundColor(.blue)

                Image(systemName: "person.crop.circle.badge.plus")
                    .renderingMode(.template)
                    .foregroundColor(.blue)
            }.font(.largeTitle)
        }
    }
}

// MARK: - Previews

#Preview { ImageDemo1() }
#Preview { ImageDemo2() }
#Preview { ImageDemo3() }
#Preview { ImageDemo4() }
#Preview { ImageDemo5() }
#Preview { ImageDemo6() }
#Preview { ImageDemo7() }
#Preview { ImageDemo8() }
#Preview { ImageDemo9() }
#Preview { ImageDemo10() }
#Preview { AsyncImageDemo1() }
