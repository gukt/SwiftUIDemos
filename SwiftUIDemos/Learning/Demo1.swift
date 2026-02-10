//
//  Demo1.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2026/1/16.
//
import SwiftUI

struct Demo1: View {
    var body: some View {
        TabView {
            Text("This is Home View")
                .tabItem {
                    Label("首页", systemImage: "house")
//                    如果图片过大，Tab 也会被撑得很大的
//                    Label("Home", image: "gbz-1")
                }
            Text("This is Settings View")
                .tabItem {
                    Label("Me", systemImage: "gear")
                }
        }
        .ignoresSafeArea()
        .border(.red)
    }
}

struct HomeView: View {
    var body: some View {
        Text("HomeView")
    }
}

struct MeView : View {
    var body: some View {
        Text("MeView")
    }
}

#Preview {
    Demo1()
}

