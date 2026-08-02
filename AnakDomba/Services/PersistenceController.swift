//
//  PersistenceController.swift
//  AnakDomba
//

import Observation
import OSLog
import SwiftData

@MainActor
@Observable
final class PersistenceController {
    private static let logger = Logger(
        subsystem: Bundle.main.bundleIdentifier ?? "com.joshuamanik.anakdomba",
        category: "Persistence"
    )

    private(set) var modelContainer: ModelContainer?
    private(set) var isLoading = false

    init() {
        load()
    }

    func load() {
        guard !isLoading else { return }

        isLoading = true
        defer { isLoading = false }

        let schema = Schema([UserReflection.self])
        let configuration = ModelConfiguration(
            "AnakDomba",
            schema: schema,
            cloudKitDatabase: .private("iCloud.com.joshuamanik.anakdomba")
        )

        do {
            modelContainer = try ModelContainer(for: schema, configurations: [configuration])
        } catch {
            modelContainer = nil
            Self.logger.error("Unable to initialize the model container: \(error.localizedDescription, privacy: .private(mask: .hash))")
        }
    }
}
