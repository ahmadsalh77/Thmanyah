//
//  ThmanyahApp.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import SwiftUI

@main
struct ThmanyahApp: App {

    init() {
        UIRefreshControl.appearance().tintColor = .white
    }

    var body: some Scene {
        WindowGroup {
            if SecurityManager.shared.isDeviceCompromised() {
                JailbreakWarningView()
            } else {
                HomeView()
            }
        }
    }
}
