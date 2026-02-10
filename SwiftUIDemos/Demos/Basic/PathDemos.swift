//
//  PathDemos.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/10/1.
//

import SwiftUI

// MARK: - PathDemo1
struct PathDemo1: View {
    let trapezoid = Path { path in
        path.move(to: .zero)
        path.addLine(to: CGPoint(x: 90, y: 0))
        path.addLine(to: CGPoint(x: 80, y: 50))
        path.addLine(to: CGPoint(x: 10, y: 50))
    }

    var body: some View {
        ZStack {
            Color.teal
            Label("Flag", systemImage: "flag.fill")
                .padding()
                .background(in: trapezoid)
        }
    }
}

// MARK: - Previews

#Preview {
    PathDemo1()
}
