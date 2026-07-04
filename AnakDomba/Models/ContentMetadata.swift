//
//  ContentMetadata.swift
//  AnakDomba
//
//  Created by OpenAI on 04/07/26.
//

import Foundation

enum BibleTranslation: String, Codable, Equatable {
    case tb1974 = "TB"
    
    var displayName: String {
        switch self {
        case .tb1974:
            return "Terjemahan Baru"
        }
    }
    
    var attribution: String {
        switch self {
        case .tb1974:
            return "Dikutip dari ALKITAB (TB) © LAI 1974"
        }
    }
}

enum ContentTheme: String, Codable, Equatable {
    case gratitude
    case joy
    case comfort
    case hope
    case peace
    case forgiveness
    case patience
    case purity
    case wisdom
    case trust
    case faith
    case courage
    case surrender
    case discernment
    case guidance
    case prayer
}

enum ContentSourceStatus: String, Codable, Equatable {
    case verified
    case needsReview
}

enum SongCategory: String, Codable, Equatable {
    case hymn
    case contemporaryWorship
    case devotional
}

enum ContentID {
    static func make(prefix: String, parts: String...) -> String {
        let rawValue = ([prefix] + parts).joined(separator: "-")
        let allowedCharacters = CharacterSet.alphanumerics
        let scalars = rawValue
            .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: .current)
            .unicodeScalars
            .map { allowedCharacters.contains($0) ? Character($0).lowercased() : "-" }
            .joined()
        
        return scalars
            .split(separator: "-")
            .joined(separator: "-")
    }
}
