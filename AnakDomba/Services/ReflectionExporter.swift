//
//  ReflectionExporter.swift
//  AnakDomba
//

import Foundation

@MainActor
enum ReflectionExporter {
    static func makeDocument(reflections: [UserReflection]) throws -> ReflectionExportDocument {
        let archive = ReflectionExportArchive(
            formatVersion: 1,
            exportedAt: .now,
            reflections: reflections.map(ReflectionExportRecord.init)
        )
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        return ReflectionExportDocument(data: try encoder.encode(archive))
    }
}
