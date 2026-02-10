//
//  MajidHeroAnimationDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/7/1.
//

import SwiftUI

// MARK: - MajidHeroAnimationDemo1

/// 当我第一次看到 SwiftUI 动画时，我感到很惊讶，只用通过更改状态值，以及在需要动画的 View 上应用 animation(...) 修改器即可
/// 本示例将使用 matchedGeometryEffect 实现 Hero 动画
///
/// Majid: Hero 动画是电影和动画中的一种特殊效果，它可以通过无缝过渡将一个图像变成另一个图像。例如，我们希望通过应用 缩放变换 从上到下 移动图像来实现变形动画。幸运的是，SwiftUI 为我们提供了一个特殊的视图修饰符，名为 matchGeometyeffect，可以很容易地实现 Hero 动画。通过将匹配的几何效应附加到多个视图，我们定义了它们之间的连接。SwiftUI 可以使用此连接来理解转换的几何形状，并在这些更改之间自动应用形状、位置和大小转换。
///
/// https://swiftwithmajid.com/2020/12/17/hero-animations-in-swiftui/

struct MajidHeroAnimationDemo1: View {
    @State private var allImages = [
        "heart.fill",
        "bandage.fill",
        "cross.fill",
        "bed.double.fill",
        "cross.case.fill",
        "pills.fill"
    ]

    @State private var selectedImages: [String] = []

    var body: some View {
        VStack {
            Text("All images")
                .font(.headline)

            allImagesView

            Spacer()

            Text("Selected images")
                .font(.headline)

            selectedImagesView
        }
    }

    private var allImagesView: some View {
        LazyVGrid(columns: [.init(.adaptive(minimum: 44))]) {
            ForEach(allImages, id: \.self) { image in
                Image(systemName: image)
                    .resizable()
                    .frame(width: 44, height: 44)
                    // 当我们在某个图片上点击时，就将它从 allImages 集合中移到 selectedImages 中
                    // SwiftUI 默认使用淡入淡出动画过渡布局的变更：
                    // 在 allImages grid 中，首先被点击的 Image 慢慢淡出的同时，后面的节点会往左移动（假设我们点击的是位于中间位置的 Image）
                    // 在 selectedImages grid 中，由于布局中要新增一个节点，所以这个 selectedImages grid 布局也会使用动画过渡
                    // 新加入的 image 会淡入进入 selectedImages grid 中
                    // NOTE: 特别提醒：需要在模拟器或真机中查看，Preview 中看不到被点击图片的“淡入淡出”（我用的是 XCode 14.2，iPhone14 Pro，不知道你们怎样）
                    .onTapGesture {
                        withAnimation(.easeIn(duration: 1)) {
                            allImages.removeAll { $0 == image }
                            selectedImages.append(image)
                        }
                    }
            }
        }
    }

    private var selectedImagesView: some View {
        LazyVGrid(columns: [.init(.adaptive(minimum: 88))]) {
            ForEach(selectedImages, id: \.self) { image in
                Image(systemName: image)
                    .resizable()
                    .frame(width: 88, height: 88)
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 5)) {
                            selectedImages.removeAll { $0 == image }
                            allImages.append(image)
                        }
                    }
            }
        }
    }
}

// MARK: - MajidHeroAnimationDemo2

struct MajidHeroAnimationDemo2: View {
    @Namespace private var imageEffect // <- Add this

    @State private var allImages = [
        "heart.fill",
        "bandage.fill",
        "cross.fill",
        "bed.double.fill",
        "cross.case.fill",
        "pills.fill"
    ]

    @State private var selectedImages: [String] = []

    var body: some View {
        VStack {
            Text("All images")
                .font(.headline)

            allImagesView

            Spacer()

            Text("Selected images")
                .font(.headline)

            selectedImagesView
        }
    }

    private var allImagesView: some View {
        LazyVGrid(columns: [.init(.adaptive(minimum: 44))]) {
            ForEach(allImages, id: \.self) { image in
                Image(systemName: image)
                    .resizable()
                    // 我们在 Image 上用了 matchedGeometryEffect 修饰符，并指定了一个唯一标识符（id）以及一个命名空间 (in)，SwiftUI 需要使用这两个参数来鉴别 View 层级结构中的哪一个 View 需要变更
                    // Majid: 如果在同一个事务中插入一个视图，而另一个具有相同标识符的视图被删除，系统将在窗口空间中插入它们的框架矩形，使其看起来是一个单独的视图从其旧位置移动到新位置。请记住，对于应用匹配的几何效果的每个视图，都应该使用唯一标识符。
                    // Majid: 不幸的是，它不能在导航链接 (NavigationLinks) 中的不同视图之间工作，但是我希望在 SwiftUI 的下一次迭代中看到这一点.
                    .matchedGeometryEffect(id: image, in: imageEffect) // <- Add this
                    .frame(width: 44, height: 44)
                    .onTapGesture {
                        withAnimation(.easeIn(duration: 1)) {
                            allImages.removeAll { $0 == image }
                            selectedImages.append(image)
                        }
                    }
            }
        }
    }

    private var selectedImagesView: some View {
        LazyVGrid(columns: [.init(.adaptive(minimum: 88))]) {
            ForEach(selectedImages, id: \.self) { image in
                Image(systemName: image)
                    .resizable()
                    .matchedGeometryEffect(id: image, in: imageEffect) // <- Add this
                    .frame(width: 88, height: 88)
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 1)) {
                            selectedImages.removeAll { $0 == image }
                            allImages.append(image)
                        }
                    }
            }
        }
    }
}

// MARK: - Previews

struct MajidHeroAnimationDemos_Previews: PreviewProvider {
    static var previews: some View {
        MajidHeroAnimationDemo1().previewDisplayName("demo1")
        MajidHeroAnimationDemo2().previewDisplayName("demo2")

    }
}
