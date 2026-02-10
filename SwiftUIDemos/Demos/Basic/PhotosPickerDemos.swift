//
//  PhotosPickerDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/5.
//

import SwiftUI

// 2022 年 WWDC，苹果终于推出了原生的 PhotosPicker 实现用从相册中选择照片，
// 这要先导入 PhotosUI 库。
import PhotosUI

/// 终于在 iOS 16 中拥有了自己的原生照片拾取器视图。
/// 该 PhotosPicker 视图支持 PHPickerViewController 所有常见功能。单选、多选、资产类型过滤、专辑切换等功能都包含在内。
///
/// 为了提高内存效率，用户选择的资产将以 PhotosPickerItem 的形式提供给我们。我们稍后将使用它来检索底层资产。
///
/// 我们可以直接使用 PhotosPicker View。
///
/// 本例只演示了如何使用 PhotosPicker View 从相册中选择照片，并没有将选择的图片显示出来。
///
/// 下一个示例将演示如何显示已选择的图片。
///
/// https://swiftsenpai.com/development/swiftui-photos-picker/
struct PhotosPickerDemo1: View {
    @State private var selectedItem: PhotosPickerItem?

    var body: some View {
        PhotosPicker(
            selection: $selectedItem,
            matching: .images,
            photoLibrary: .shared()
        ) {
            Label("Select a photo", systemImage: "photo")
        }
    }
}

/// 使用 Data 的形式检索用户选择的资产。
///
/// 处理资产选择的方法非常简单。其概念是使用 PhotosPicker 视图的 onChange() 修改器来检测 selectedItem 的变化。然后，我们将使用 selectedItem 的 loadTransferable() 方法来获取底层资产。
///
/// 警告：⚠️ 如果您观看过有关视图的 WWDC: https://developer.apple.com/videos/play/wwdc2022/10023/ 会议 PhotosPicker，您会注意到我们检索所选图像的方式与我们在视频中看到的方式略有不同。我们不是以 的形式加载它Image，而是以 的形式加载它Data。
///
/// 正如此论坛帖子 https://developer.apple.com/forums/thread/709764?answerId=719540022#719540022 中所解释的，该 Image 类型仅支持 public.png 其内容类型。如果照片选择器包含 png 以外类型的资源 ，例如 jpeg 或 heic，我们将无法检索它。在 Apple 添加更多内容类型支持之前，从照片选择器检索图像时 Image 仍然建议使用 Data。
///
/// 在整篇文章中，我一直在 iOS 上运行示例代码，但实际上，示例代码在 macOS、iPadOS 和 watchOS 上运行得完全正常。 据苹果公司称，照片选择器将根据平台和可用屏幕空间自动选择最佳布局。对于那些需要支持多个平台的人来说，这肯定会非常方便。
///
/// gu: 总结出从选取图片到最后呈现的基本流程为：
///
/// 1. 提供一个 PhotosPicker，它可以指定一个 Label，点击它就可以在 Sheet 打开照片选择器。这一步需要提供一个绑定变量，PhotosPicker 可以一次选取一个或多个。
/// 2. 使用 onChange(of:) 或 task(id:) 监控 slectedItem （PhotosPickerItem类型）是否有变化，一旦有变化就调用其 loadTranserable 方法，读取图片内容到一个 selectedImageData 状态变量中
/// 3. 一旦 selectedImageData 有值，就使用 UIImage 实例化。
/// 4. 再使用 Image(uiImage:) 将其显示在界面上。
///
/// https://swiftsenpai.com/development/swiftui-photos-picker/
struct PhotosPickerDemo2: View {
    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImageData: Data? = nil

    var body: some View {
        VStack {
            PhotosPicker(
                selection: $selectedItem,
                matching: .images,
                photoLibrary: .shared()
            ) {
                Label("Select a photo", systemImage: "photo")
            }
            .controlSize(.large)
            .buttonStyle(.borderedProminent)
            // 通过检测 selectedItem 是否发生了变化，一旦发生了变化就说明用户选择了照片，然后我们就可以通过 selectedItem 的 loadTransferable() 方法来获取底层资产。
            // gu: 也可以使用 task(id:) 会更直观简洁，这是我从 Majid 的帖子里学到的，下面有示例。
            .onChange(of: selectedItem) { newItem in // PhotosPickerItem
                // PhotosPickerItem.supportedContentTypes 返回 PhotosPickerItem 的所有支持的内容类型，按最受欢迎到最不受欢迎的顺序排列。然后我们可以通过判断支持的返回类型使用不同的 Transferable 类型来接收从相册中选择的图片。
                // 模拟器内默认的第一张图片类型为 heic，其他为 jpeg
                //
                // HEIC 是新出的一种图像格式，苹果的iOS 11更新后，iPhone 7 及其后硬件，在拍摄照片时默认存储为HEIC格式。与JPG相比，它占用的空间更小，画质更加无损。HEIC 格式照片支持 iOS11 及 macOS High Sierra（10.13）及更新版本。但是此种格式是无法在Windows中直接使用自带的看图软件打开（疑似Windows10 RS4开始支持该格式）。
                // 所以如果想要在电脑中查看HEIC图片，最好先将HEIC转JPG，这样就可以在PC上打开iPhone HEIC照片了
                print("Supported ContentTypes: \(String(describing: selectedItem?.supportedContentTypes))")

                Task {
                    // Retrive selected asset in the form of Data
                    if let data = try? await newItem?.loadTransferable(type: Data.self) {
                        selectedImageData = data
                    }
                }
            }

            if let selectedImageData,
               let uiImage = UIImage(data: selectedImageData)
            {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 250, height: 250)
            }
        }
    }
}

/// 这是对 PhotosPickerDemo2 的另一种方式调用 Task。
///
/// https://swiftwithmajid.com/2023/04/25/photospicker-in-swiftui/
struct PhotosPickerDemo2_1: View {
    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImageData: Data? = nil

    var body: some View {
        VStack {
            Text("PhotosPickerDemo2_1")

            PhotosPicker(
                selection: $selectedItem,
                matching: .images,
                photoLibrary: .shared()
            ) {
                Label("Select a photo", systemImage: "photo")
            }
            .controlSize(.large)
            .buttonStyle(.borderedProminent)
            // Adds an asynchronous task to perform before this view appears.
            // 当被修饰试图出现时，执行一个异步任务。
            // task 的 id 参数是一个 Equatable 的，它是被监视的数据，如果发生变化就会执行指定的异步逻辑，这和使用 onChange(of:) 实现同样的效果。但是比上面一个更简洁易懂。
            .task(id: selectedItem) {
                print("Supported ContentTypes: \(String(describing: selectedItem?.supportedContentTypes))")
                if let data = try? await selectedItem?.loadTransferable(type: Data.self) {
                    selectedImageData = data
                }
            }

            if let selectedImageData,
               let uiImage = UIImage(data: selectedImageData)
            {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 250, height: 250)
            }
        }
    }
}

/// 这是对 PhotosPickerDemo2 的另一种方式调用 Task。
///
struct PhotosPickerDemo2_2: View {
    @State private var selectedItem: PhotosPickerItem?
    @State private var image: Image?

    var body: some View {
        VStack {
            Text("PhotosPickerDemo2_2")

            PhotosPicker(
                selection: $selectedItem,
                matching: .images,
                photoLibrary: .shared()
            ) {
                Label("Select a photo", systemImage: "photo")
            }
            .controlSize(.large)
            .buttonStyle(.borderedProminent)
            .task(id: selectedItem) {
                print("Supported ContentTypes: \(String(describing: selectedItem?.supportedContentTypes))")

                // 这里我们尝试使用 Image 来加载已选择的图片。
                // Image 也是符合 Transferable 协议的。
                // 实验证明：Image 也是可以接收 jpeg 格式和 heic 格式的，** 只是显示 heic 时上下颠倒了。** TODO：这是为什么？
                if let data = try? await selectedItem?.loadTransferable(type: Image.self) {
                    image = data
                }
            }

            if let image {
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: 250, height: 250)
            }
        }
    }
}

/// 加载多张图片。
///
/// https://www.appcoda.com/swiftui-photospicker/
struct PhotosPickerDemo3: View {
    @State private var selectedItems: [PhotosPickerItem] = []
    @State private var selectedPhotosData: [Data] = []

    var body: some View {
        VStack {
            PhotosPicker(
                selection: $selectedItems,
                maxSelectionCount: 5,
                matching: .images
            ) {
                Label("Select a photo", systemImage: "photo")
            }
            // 也可以使用 task(id:) 会更直观简洁。
            .onChange(of: selectedItems) { newItems in // [PhotosPickerItem] 类型
                for newItem in newItems {
                    Task {
                        if let data = try? await newItem.loadTransferable(type: Data.self) {
                            selectedPhotosData.append(data)
                        }
                    }
                }
            }

            ScrollView {
                VStack {
                    ForEach(selectedPhotosData, id: \.self) { photoData in
                        if let image = UIImage(data: photoData) {
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFit()
                                .cornerRadius(10.0)
                                .padding(.horizontal)
                        }
                    }
                }
            }
        }
    }
}

struct PhotosPickerDemo4: View {
    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImageData: Data? = nil

    var body: some View {
        VStack {
            Text("PhotosPickerDemo4")

            PhotosPicker(
                selection: $selectedItem,
                matching: .images,
                photoLibrary: .shared()
            ) {
                Label("Select a photo", systemImage: "photo")
            }
            .controlSize(.large)
            .buttonStyle(.borderedProminent)
            .task(id: selectedItem) {
                print("Supported ContentTypes: \(String(describing: selectedItem?.supportedContentTypes))")
                if let data = try? await selectedItem?.loadTransferable(type: Data.self) {
                    selectedImageData = data
                }
                
                if let selectedItem, let localID = selectedItem.itemIdentifier {
                    let result = PHAsset.fetchAssets(withLocalIdentifiers: [localID], options: nil)
                    if let asset = result.firstObject {
                        print("Got " + asset.debugDescription)
                    } else {
                        print("😿 Asset info not found.")
                    }
                }
            }

            if let selectedImageData,
               let uiImage = UIImage(data: selectedImageData)
            {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 250, height: 250)
            }
        }
    }
}

//
// #Preview { PhotosPickerDemo1() }
 #Preview { PhotosPickerDemo2() }
// #Preview { PhotosPickerDemo2_1() }
// #Preview { PhotosPickerDemo2_2() }
// #Preview { PhotosPickerDemo3() }
//#Preview { PhotosPickerDemo4() }
