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
    private let modelContainer: ModelContainer = {
        let schema = Schema([UserReflection.self])
        let configuration = ModelConfiguration(
            "AnakDomba",
            schema: schema,
            cloudKitDatabase: .private("iCloud.com.joshuamanik.anakdomba")
        )
        
        do {
            return try ModelContainer(for: schema, configurations: [configuration])
        } catch {
            fatalError("Failed to create SwiftData container: \(error)")
        }
    }()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(modelContainer)
    }
}
