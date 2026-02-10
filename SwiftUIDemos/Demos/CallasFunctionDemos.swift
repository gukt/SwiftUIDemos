//
//  CallasFunctionDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2024/1/6.
//

import SwiftUI

struct CallasFunctionDemo1: View {
    var body: some View {
        NavigationStack {
            Text("Hello, World!")
                .toolbar { toolbarContent }
        }
    }

    @ViewBuilder var toolbarContent: some View {
        Button("Add", systemImage: "plus") {}
    }

    struct FirstView: View {
        var body: some View {
            Button("Add a photo") {}
        }
    }
}

#Preview {
    CallasFunctionDemo1()
}
