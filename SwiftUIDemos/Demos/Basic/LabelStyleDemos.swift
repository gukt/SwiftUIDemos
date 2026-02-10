//
//  LabelStyleDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/6.
//

import SwiftUI

// TODO: 待完成
struct AdaptiveLabelStyle: LabelStyle {
    var spacing = 16.0
    @ScaledMetric private var iconSize = 24.0
    @ScaledMetric private var fontSize = 17.0
    @ScaledMetric private var padding = 8.0
    
    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: spacing) {
            configuration.icon
            configuration.title
        }
    }
}

struct LabelStyleDemos: View {
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    LabelStyleDemos()
}
