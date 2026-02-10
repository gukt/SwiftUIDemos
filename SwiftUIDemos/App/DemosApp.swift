//
//  DemosApp.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/6.
//

import SwiftUI

@main
struct MyApp: App {
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .onChange(of: scenePhase) { newScenePhase in
            if newScenePhase == .background {
                print("cache.empty()")
            }
        }
    }
}
