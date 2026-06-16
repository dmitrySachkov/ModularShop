//
//  ModularShopApp.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI
import SwiftData

@main
struct ModularShopApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        
        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    @State private var coordinator: AppCoordinator
    
    init() {
        _coordinator = State(initialValue: AppAssembly.makeCoordinator())
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
        .environment(coordinator)
    }
}
