//
//  SimpleLayoutDemoContentView.swift
//  AppSample
//
//  Created by ktgu on 2023/6/4.
//  Copyright © 2023 Apple. All rights reserved.
//

import SwiftUI

struct Message {
    var initials: String = "Foo"
    var content: String = "Bar"
}

// https://developer.apple.com/documentation/swiftui/laying-out-a-simple-view
struct MessageRow: View {
    let message: Message

    var body: some View {
        HStack(alignment: .top) {
            ZStack {
                Circle()
                    .fill(.yellow)
                Text(message.initials)
            }
            .frame(width: 40)
            .border(.red)
            Text(message.content)
        }
        .padding()
        .border(.blue)
    }
}

struct SimpleLayoutDemoContentView: View {
    var body: some View {
        MessageRow(message: Message(initials: "MR", content: "However, if you select the circle in Xcode, or temporarily add a border to the circle, you can see the tops of the views do in fact align. For more information on inspecting the size of a view"))
    }
}

struct SimpleLayoutDemoContentView_Previews: PreviewProvider {
    static var previews: some View {
        SimpleLayoutDemoContentView()
    }
}
