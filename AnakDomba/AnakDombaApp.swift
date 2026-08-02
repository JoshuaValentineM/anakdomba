//
//  AnakDombaApp.swift
//  AnakDomba
//
//  Created by Joshua Valentine Manik on 10/04/26.
//

import SwiftUI
import SwiftData

@main
struct AnakDombaApp: App {
    @State private var persistenceController = PersistenceController()
    
    var body: some Scene {
        WindowGroup {
            if let modelContainer = persistenceController.modelContainer {
                ContentView()
                    .modelContainer(modelContainer)
            } else {
                PersistenceUnavailableView(
                    isRetrying: persistenceController.isLoading,
                    retry: persistenceController.load
                )
            }
        }
    }
}
