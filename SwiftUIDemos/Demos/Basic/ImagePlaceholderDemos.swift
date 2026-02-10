//
//  ImagePlaceholderDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/23.
//

import SwiftUI

/// 通用的图片占位符视图。
///
struct ImagePlaceholder: View {
    var mode: SizeMode
    var systemImage: String?
    var backgroundColor: Color
    var cornerRadius: CGFloat = 0

    /// 初始化一个 ImagePlaceholder 实例。
    ///
    /// 默认提供一个灰色背景，如果你不需要默认的背景，而是要自己通过 background(:) 修改器设置背景，请将其指定为 nil 或 Color.clear。
    ///
    /// 如果不想中间显示一个占位图标，就不需要设置 systemImage 参数。如果设置了该参数，但指定的大小不符合规定，也不会显示图标。
    ///
    init(_ mode: SizeMode = .flexible(0.618 / 2), systemImage: String? = nil, backgroundColor: Color? = .gray.opacity(0.2), cornerRadius: CGFloat = 0) {
        self.mode = mode
        self.systemImage = systemImage
        self.cornerRadius = cornerRadius

        if let backgroundColor {
            self.backgroundColor = backgroundColor
        } else {
            self.backgroundColor = .clear
        }
    }

    var backgroundView: some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(backgroundColor)
    }

    var body: some View {
        // 如果为弹性模式，需要使用 GeometryReader 获取父视图的尺寸。
        if case let .flexible(paddingRatio) = mode {
            GeometryReader { geo in
                if let systemImage, paddingRatio > 0 {
                    Image(systemName: systemImage)
                        .resizable()
                        .aspectRatio(1, contentMode: .fit)
                        .padding(geo.size.width * paddingRatio)
                        .background(backgroundColor, in: .rect(cornerRadius: cornerRadius))
                } else {
                    backgroundView
                }
            }
        } else if case let .fixed(size, imageSize) = mode {
            if let systemImage, let imageSize, imageSize > 0 {
                ZStack {
                    backgroundView
                        .frame(width: size, height: size)

                    Image(systemName: systemImage)
                        .resizable()
                        .aspectRatio(1, contentMode: .fit)
                        .frame(width: imageSize, height: imageSize)
                }
            } else {
                backgroundView
                    .frame(width: size, height: size)
            }
        }
    }

    /// 计算尺寸的模式。
    enum SizeMode {
        /// 自适应模式。当我们希望占位符的大小不是固定的，而是和父容器保持一致时可选择该模式，提供一个 paddingRatio 参数，它是一个比例，乘以占位符 frame 大小计算图标的内边距。
        case flexible(CGFloat)

        /// 固定大小模式。
        ///
        /// - Paramters:
        ///     - 第一个参数：指定占位符整体大小；
        ///     - 第二个参数：指定图标大小（可选），如果为nil 或负数，则表示只显示背景图不显示小图标。
        case fixed(CGFloat, CGFloat?)
    }
}

struct ImagePlaceholderDemo2: View {
    var body: some View {
        VStack {
            Spacer()

            ScrollView(.horizontal) {
                LazyHStack(alignment: .bottom) {
                    ForEach(6 ..< 20) { index in
                        let size: CGFloat = .init(8 * index)
                        ImagePlaceholder(
                            systemImage: "music.note.list"
                        )
                        .frame(width: size, height: size)
                        .foregroundStyle(.white)
                        .background(.red)
                        .background(in: .rect(cornerRadius: 8))
                    }
                }
            }

            ImagePlaceholder(systemImage: " camera.fill")

            Image(systemName: "camera.fill")
                .imageScale(.large)
                .foregroundStyle(.gray)
                .frame(width: 64, height: 64)
                .background(.gray.opacity(0.5), in: .circle)
        }
    }
}

/// 一直希望构建一个通用的 Placeholder，就像上面那样，不过使用过程中总是有顾虑，没有使用原生的视图修改器那么酣畅淋漓。自己封装的总是害怕某一个环境没考虑到，就来修改这个耦合度很高的自定义视图，继续的时候又害怕其他地方受到影响。
/// 组合方式最大的好处时，修改一个地方不用当心其他地方受影响。
struct ImagePlaceholderDemo1: View {
    var body: some View {
        VStack {
            Image(systemName: "music.note.list")
                .font(.system(size: 35))
                .frame(width: 100, height: 100)
                .background(.gray.opacity(0.2), in: .circle)
                .foregroundColor(.gray)

            Image(systemName: "music.note.list")
                .font(.system(size: 35))
                .frame(width: 100, height: 100)
                .background(.red, in: .circle)
                .foregroundColor(.white)

            Image(systemName: "music.note.list")
                .font(.system(size: 35))
                .frame(width: 100, height: 100)
                .background(.gray.opacity(0.2), in: .rect(cornerRadius: 8))
                .foregroundColor(.gray)

            Image(systemName: "music.note.list")
                .font(.system(size: 35))
                .frame(width: 100, height: 100)
                .background(.gray.opacity(0.2), in: .rect(cornerRadius: 8))
                .foregroundColor(Color.red)

            Image(systemName: "music.note.list")
                .font(.system(size: 35))
                .frame(width: 100, height: 100)
                .background(.gray.opacity(0.2), in: .rect(cornerRadius: 8))
                .foregroundColor(Color.accentColor)

            Image(systemName: "music.note.list")
                .font(.system(size: 35))
                .frame(width: 100, height: 100)
                .background(.red, in: .rect(cornerRadius: 8))
                .foregroundColor(Color.white)

            Image(systemName: "music.note.list")
                .frame(width: 100, height: 100)
                .background(.red, in: .rect(cornerRadius: 8))
                .foregroundColor(Color.white)
                .imageScale(.large) // 系统提供了三种缩放尺寸，最大的也就这么大了，如果需要更大，需要通过 font 来指定文本大小。imageScale 不太适合大缩略图，但它很适合类似像加一个照相机显示
        }
    }
}

#Preview { ImagePlaceholderDemo1() }
#Preview { ImagePlaceholderDemo2() }
