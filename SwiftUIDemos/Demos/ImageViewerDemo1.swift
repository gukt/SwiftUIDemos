//
//  ImageViewerDemo1.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/12/7.
//

import SwiftUI

/// https://www.freexyz.cn/dev/142078.html
struct ImageViewerDemo1: View {
    var uiImage: UIImage
    @State private var scale: CGFloat = 1.0
    var maxScale: CGFloat = 4

    // 稳定的放大倍数，放大手势以此为基准来改变 zoomScale 的值
    @State private var steadyStateZoomScale: CGFloat = 1
    // 放大手势缩放过程中产生的倍数变化
    @GestureState private var gestureZoomScale: CGFloat = 1

    // 变成了只读属性，当前图片被放大的倍数
    var zoomScale: CGFloat {
        steadyStateZoomScale * gestureZoomScale
    }

    func imageSize(_ size: CGSize) -> CGSize {
        let hZoom = size.width / uiImage.size.width
        let vZoom = size.height / uiImage.size.height
        return uiImage.size * min(hZoom, vZoom) * scale * zoomScale
    }

    // 双击图片后，图片在原始尺寸和最大尺寸之间往复。
    var doubleTapGesture: some Gesture {
        TapGesture(count: 2)
            .onEnded {
                withAnimation {
                    scale = scale > 1 ? 1 : maxScale
                }
            }
    }

    var zoomGesture: some Gesture {
        MagnificationGesture()
            .updating($gestureZoomScale) { currentZoomScale, gestureZoomScale, _ in
                gestureZoomScale = currentZoomScale
            }
            .onEnded { gestureScaleAtEnd in
                steadyStateZoomScale *= gestureScaleAtEnd
                ensureScale()
            }
    }

    // 确保通过捏合缩放后的放大倍数在 1 和 maxScale 之间
    func ensureScale() {
        withAnimation {
            if steadyStateZoomScale < 1 {
                steadyStateZoomScale = 1
                Haptics.impact(.light)
            } else if steadyStateZoomScale > maxScale {
                steadyStateZoomScale = maxScale
                Haptics.impact(.light)
            }
        }
    }

    var body: some View {
        GeometryReader { geo in
            let imageSize = imageSize(geo.size)

            ScrollView([.horizontal, .vertical]) {
                image
                    .gesture(doubleTapGesture)
//                    .gesture(zoomGesture)
                    .frame(width: imageSize.width, height: imageSize.height)
            }
            .background(.black)
        }
        .ignoresSafeArea()
        .gesture(zoomGesture)
    }

    var image: some View {
        Image(uiImage: uiImage)
            .resizable()
            .aspectRatio(contentMode: .fit)
    }
}

extension CGSize {
    /// Size * scale
    static func * (lhs: Self, rhs: CGFloat) -> CGSize {
        CGSize(width: lhs.width * rhs, height: lhs.height * rhs)
    }
}

enum Haptics {
    static func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
    }
}

#Preview {
    ImageViewerDemo1(
        uiImage: UIImage(named: "turtle")!
    )
}
