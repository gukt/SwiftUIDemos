//
//  SingleImageViewer.swift
//  SwiftUIImageDemos
//
//  Created by Gu Kaitong  on 2024/1/5.
//

import SwiftUI

extension CGSize {
    // 扩展 + 运算符，用于 CGSize 的叠加。
    static func + (lhs: CGSize, rhs: CGSize) -> CGSize {
        CGSize(width: lhs.width + rhs.width, height: lhs.height + rhs.height)
    }

    // 同时也扩展一个 += 运算符。
    static func += (lhs: inout CGSize, rhs: CGSize) {
        lhs = lhs + rhs
    }
}

struct SingleImageViewer: View {
    private let maxScale = 4.0
    /// 用于实时接收捏合手势的缩放比例, 用于更新图片的缩放比例。
    /// NOTE：当手势结束时，该值会自动回到初始值。
    @GestureState private var zoomGestureScale: CGFloat = 1.0
    @State private var zoomScale: CGFloat = 1.0
    @State private var offset: CGSize = .zero
    @State private var lastOffset: CGSize = .zero

    var body: some View {
        ZStack {
            Color.black
            Image("gbz-1")
                .resizable()
                .scaledToFit()
                .scaleEffect(zoomScale * zoomGestureScale)
                .offset(offset)
                .gesture(MagnificationGesture()
                    .updating($zoomGestureScale) { currentState, gestureState, _ in
                        print("MagnificationGesture updating: \(currentState), \(gestureState)")
                        gestureState = currentState
                    }
                    .onEnded { value in
                        print("MagnificationGesture onEnded: \(value)")

                        // 每次松开手指，都是基于上一次缩放的比例的基础上缩放。
                        // NOTE: 这一段不要放到 withAnimation 中，不然表现会有点怪异。
                        zoomScale = zoomScale * value

                        // 缩放比例越界检查，如果越界，以动画形式恢复到 1 或 maxScale。
                        withAnimation {
                            // 缩放比例越界检查。
                            if zoomScale < 1 {
                                zoomScale = 1
                                Haptics.impact(.light)
                            } else if zoomScale > maxScale {
                                zoomScale = maxScale
                                Haptics.impact(.light)
                            }
                        }
                    }
                    .simultaneously(with: DragGesture()
                        .onChanged { value in
                            print("DragGesture onChanged: \(value.translation)")

                            // NOTE: onChanged 是会频繁多次调用的，所以每次拖动都是基于一个上次 offset 值，而不能每次都是用 offset 基础上叠加，那样就会一下拖到影子都看不见。
                            // TODO: 扩展一个 + 运算符。
                            //                            offset = CGSize(
                            //                                width: value.translation.width + lastOffset.width,
                            //                                height: value.translation.height + lastOffset.height
                            //                            )
                            offset = value.translation + lastOffset
                        }
                        .onEnded { value in
                            print("DragGesture onEnded: \(value)")
                            lastOffset = offset
                        }
                    )
                )
                .gesture(TapGesture(count: 2).onEnded {
                    withAnimation {
                        zoomScale = zoomScale > 1 ? 1 : maxScale
                    }
                })
                .overlay {
                    VStack {
                        Text("zoomScale: \(zoomScale)")
                        Text("zoomGestureScale: \(zoomGestureScale)")
                        Text("lastOffset: \(lastOffset.debugDescription)")
                        Text("offset: \(offset.debugDescription)")
                    }
                    .foregroundStyle(.white)
                    .padding()
                    .background(.black.opacity(0.5), in: .rect(cornerRadius: 6))
                }
        }
        .ignoresSafeArea()
    }
}

struct SingleImageViewer1_1: View {
    @State private var currentAmount = 0.0
    @State private var finalAmount = 1.0
    @GestureState private var zoomScale: CGFloat = 1.0

    var body: some View {
        ZStack {
            Color.black
            Image("gbz-1")
                .resizable()
                .scaledToFit()
                .scaleEffect(finalAmount + currentAmount)
                .gesture(MagnificationGesture()
                    .updating($zoomScale) { currentState, gestureState, _ in
                        print("MagnificationGesture updating: \(currentState), \(gestureState)")
                        gestureState = currentState
                    }
                    .onChanged { amount in
                        print("MagnificationGesture onChanged: \(amount)")
                        currentAmount = amount - 1
                    }
                    .onEnded { value in
                        print("MagnificationGesture onEnded: \(value)")
                        finalAmount += currentAmount
                        currentAmount = 0
                    }
                )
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

#Preview {
    SingleImageViewer()
}
