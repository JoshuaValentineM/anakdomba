//
//  Verse.swift
//  AnakDomba
//
//  Created by Joshua Valentine Manik on 17/04/26.
//

import Foundation

struct Verse: Identifiable, Equatable {
    let id: String
    let reference: String
    let text: String
    let translation: BibleTranslation
    let prompt: String
    let themes: [ContentTheme]
    let sourceStatus: ContentSourceStatus
    
    init(
        id: String? = nil,
        reference: String,
        text: String,
        translation: BibleTranslation = .tb1974,
        prompt: String,
        themes: [ContentTheme],
        sourceStatus: ContentSourceStatus = .needsReview
    ) {
        self.id = id ?? ContentID.make(prefix: translation.rawValue, parts: reference)
        self.reference = reference
        self.text = text
        self.translation = translation
        self.prompt = prompt
        self.themes = themes
        self.sourceStatus = sourceStatus
    }
}
