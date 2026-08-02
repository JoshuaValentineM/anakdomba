//
//  ReflectionExportRecord.swift
//  AnakDomba
//

import Foundation

struct ReflectionExportRecord: Codable {
    let id: UUID
    let emotionLabel: String
    let emotionEmoji: String
    let verseReference: String
    let verseText: String
    let songTitle: String
    let songArtist: String
    let presenceText: String
    let gratitudeText: String
    let reviewText: String
    let verseReflectionText: String
    let songReflectionText: String
    let actionText: String
    let createdAt: Date
    let updatedAt: Date

    init(reflection: UserReflection) {
        id = reflection.id
        emotionLabel = reflection.emotionLabel
        emotionEmoji = reflection.emotionEmoji
        verseReference = reflection.verseReference
        verseText = reflection.verseText
        songTitle = reflection.songTitle
        songArtist = reflection.songArtist
        presenceText = reflection.presenceText
        gratitudeText = reflection.gratitudeText
        reviewText = reflection.reviewText
        verseReflectionText = reflection.verseReflectionText
        songReflectionText = reflection.songReflectionText
        actionText = reflection.actionText
        createdAt = reflection.createdAt
        updatedAt = reflection.updatedAt
    }
}
