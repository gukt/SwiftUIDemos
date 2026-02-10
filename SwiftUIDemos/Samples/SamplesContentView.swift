//
//  SamplesContentView.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/10.
//

import SwiftUI

struct AccordingView: View {
    var items = ["Item 1", "Item 2", "Item 3"]
    @State private var expandedItem: String? = nil
    @State private var selectedInterval = "日"
    let intervals = ["日", "周", "月", "年"]
    var body: some View {
        List {
            ForEach(items, id: \.self) { item in
                DisclosureGroup(
                    isExpanded: Binding<Bool>(
                        get: { expandedItem == item },
                        set: { expandedItem = $0 ? item : nil }
                    ),
                    content: {
                        // 这里是展开的内容
                        //                        Text("Detail for \(item)")
                        Picker("选择间隔", selection: $selectedInterval) {
                            ForEach(intervals, id: \.self) { interval in
                                Text(interval)
                            }
                        }
                        .pickerStyle(.inline)
                    },
                    label: {
                        // 这里是列表项的标签
                        Text(item)
                    }
                )
            }
        }
    }
}

struct RepeatSettingView: View {
    @State private var showCustomSettings = false
    @State private var frequency = "每天"
    @State private var isCustomSelected = false
    @State private var repeatPeriod = "日"
    @State private var repeatEvery = "3"

    let presets = ["每天", "每周", "每两周", "每月", "每年"]
    let repeatPeriods = ["日", "周", "月", "年"]
    let repeatRanges = Array(1 ... 1000).map { String($0) }

    var body: some View {
        VStack(alignment: .leading) {
            Text("重复")
                .font(.headline)
                .padding(.vertical)

            ForEach(presets, id: \.self) { preset in
                HStack {
                    Text(preset)
                    Spacer()
                    Image(systemName: preset == frequency ? "checkmark" : "")
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    frequency = preset
                    isCustomSelected = false
                }
            }

            HStack {
                Text("自定义")
                Spacer()
                Image(systemName: isCustomSelected ? "chevron.up" : "chevron.down")
            }
            .contentShape(Rectangle())
            .onTapGesture {
                isCustomSelected.toggle()
            }

            if isCustomSelected {
                VStack(alignment: .leading, spacing: 10) {
                    Text("频率")
                        .onTapGesture {
                            // Handle frequency picker
                        }

                    Text("每")
                        .onTapGesture {
                            // Handle repeat every picker
                        }

                    Text("日程将每 \(repeatEvery) 天重复一次")
                        .font(.caption)
                }
                .padding(.leading)
            }
        }
        .padding()
    }
}

struct SamplesContentView: View {
    var body: some View {
        Text("Hello")
    }
}

struct SamplesContentView_Previews: PreviewProvider {
    static var previews: some View {
        SamplesContentView()
    }
}
