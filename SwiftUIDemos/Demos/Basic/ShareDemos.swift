//
//  ShareDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/12.
//

import SwiftUI

struct ShareDemo1: View {
    var body: some View {
        NavigationStack {
            Text("Hello, World!")
                .toolbar {
                    ShareLink("Learn Swift here", item: URL(string: "https://www.hackingwithswift.com")!)

                    ShareLink(
                        item: URL(string: "https://www.admin.ch")!,
                        preview: SharePreview(
                            "Switzerland's flag: it's a big plus.",
                            image: Image(systemName: "leaf")
                        )
                    )
                }
        }
    }
}

#Preview {  ShareDemo1() }
