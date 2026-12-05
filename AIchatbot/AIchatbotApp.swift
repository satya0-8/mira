//
//  AIchatbotApp.swift
//  AIchatbot
//
//

import SwiftUI
import SwiftData

@main
struct AIchatbotApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            // Keep old models for migration
            ChatSession.self,
            ChatMessage.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup("Mira") {
            ContentView()
        }
        .windowResizability(.contentSize)
        .commands {
            SidebarCommands()
        }
        .modelContainer(sharedModelContainer)
    }
}
