//
//  MultipleSelectionListDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/24.
//

import SwiftUI

// struct MultipleSelectionListRow: View {
//    var content: T
//    @Binding var isSelected: Bool
//
//    var body: some View {
//        HStack {
//            Text(content)
//            Spacer()
//            if isSelected {
//                Image(systemName: "checkmark.seal")
//                    .foregroundColor(.accentColor)
//            }
//        }
//    }
// }

// struct MultipleSelectionList<Label, SelectionValue, Content>: View where Label: View, SelectionValue: Hashable, Content:View {
//    var data: [] = []
//    @Binding var selection: Set<String>
//
//    var body: some View {
//        // TODO: 移到 List 中来试试
//        List {
//            ForEach(data, id: \.self) { item in
//                MultipleSelectionListRow(
//                    content: item,
//                    isSelected: Binding {
//                        item.starts(with: "A")
//                    } set: { isSelected in
//                        if isSelected {
//                            selection.insert(item)
//                        } else {
//                            selection.remove(item)
//                        }
//                    }
//                )
//            }
//        }
//    }
// }

// extension MultipleSelectionList where Label == Text {
//      init<S>(_ title: S, selection: Binding<SelectionValue>, @ViewBuilder content: () -> Content) where S : StringProtocol
// }

struct MultipleSelectionListDemos: View {
    var fruits = ["Apple", "Orange", "Banana"]
    @State private var selectedFruits: Set<String> = ["Orange"]
    @State private var favoriteFruite = "Orange"

    var body: some View {
        // 实现一个类似 Inline 风格的 Picker 显示，可多选的列表
        List {
            Picker("最喜欢的水果", selection: $favoriteFruite) {
                ForEach(fruits, id: \.self) { fruit in
                    Text(fruit)
                }
            }
            .pickerStyle(.inline)

//            Text("最喜欢的水果")

            ForEach(fruits, id: \.self) { fruit in
                Button {
                    if selectedFruits.contains(fruit) {
                        selectedFruits.remove(fruit)
                    } else {
                        selectedFruits.insert(fruit)
                    }
                } label: {
                    HStack {
                        Text(fruit).foregroundColor(.primary)
                        Spacer()
                        if selectedFruits.contains(fruit) {
                            Image(systemName: "checkmark")
                                .fontWeight(.semibold)
//                                .foregroundColor(.accentColor)
                        }
                    }
                }
            }
            Text("已选择的水果: \(selectedFruits.description)")
        }
    }
}

struct MultipleSelectionListDemos_Previews: PreviewProvider {
    static var previews: some View {
        MultipleSelectionListDemos()
    }
}
