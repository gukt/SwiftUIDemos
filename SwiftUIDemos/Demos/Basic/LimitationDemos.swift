//
//  LimitationDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/12.
//

import SwiftUI

struct LimitationDemo1: View {
    @State private var showSheet = false

    var body: some View {
        VStack {
            Menu("Menu") {
                Button("Baz") {
                    print("The button item 'baz' clicked.")
                    showSheet.toggle() // Sheet 不能展现
                }
                .sheet(isPresented: $showSheet) {
                    Text("你看不到这段文字")
                }
            }
        }
    }
}

#Preview { LimitationDemo1() }
