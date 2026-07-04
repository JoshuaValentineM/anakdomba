//
//  Song.swift
//  AnakDomba
//
//  Created by Joshua Valentine Manik on 17/04/26.
//

import Foundation

struct Song: Identifiable, Equatable {
    let id: String
    let title: String
    let artist: String
    let category: SongCategory
    let themes: [ContentTheme]
    let sourceStatus: ContentSourceStatus
    
    init(
        id: String? = nil,
        title: String,
        artist: String,
        category: SongCategory,
        themes: [ContentTheme],
        sourceStatus: ContentSourceStatus = .needsReview
    ) {
        self.id = id ?? ContentID.make(prefix: "song", parts: title, artist)
        self.title = title
        self.artist = artist
        self.category = category
        self.themes = themes
        self.sourceStatus = sourceStatus
    }
}
