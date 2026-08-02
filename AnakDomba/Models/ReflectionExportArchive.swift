//
//  ReflectionExportArchive.swift
//  AnakDomba
//

import Foundation

struct ReflectionExportArchive: Codable {
    let formatVersion: Int
    let exportedAt: Date
    let reflections: [ReflectionExportRecord]
}
