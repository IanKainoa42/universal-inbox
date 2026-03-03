//
//  UniversalInboxApp.swift
//  UniversalInbox
//
//  Main app entry point. Configures shared AppState and handles
//  scene phase changes to persist data on background/inactive transitions.
//

import SwiftUI

@main
struct UniversalInboxApp: App {
    @State private var appState = AppState()
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(appState)
        }
        .onChange(of: scenePhase) { _, newPhase in
            if newPhase == .background || newPhase == .inactive {
                appState.save()
            }
        }
    }
}
