import SwiftUI
import Testing
@testable import AnakDomba

@Suite("Emotion matching")
struct EmotionMatcherTests {
    private let emotions = [
        Emotion(emoji: "😡", label: "Marah", color: .red),
        Emotion(emoji: "😰", label: "Takut", color: .teal),
        Emotion(emoji: "☹️", label: "Sedih", color: .blue)
    ]

    @Test("Matches complete words without matching substrings")
    func matchesWholeWords() {
        let keywords = [
            "Marah": ["marah"],
            "Takut": ["takut"],
            "Sedih": ["sedih"]
        ]

        let exactMatch = EmotionMatcher.suggestions(
            for: "Aku sedang marah",
            emotions: emotions,
            keywords: keywords
        )
        let substringMatch = EmotionMatcher.suggestions(
            for: "Hari ini cerah",
            emotions: emotions,
            keywords: keywords
        )

        #expect(exactMatch.map(\.label) == ["Marah"])
        #expect(substringMatch.isEmpty)
    }

    @Test("Ranks more specific matches first and honors the limit")
    func ranksAndLimitsMatches() {
        let keywords = [
            "Marah": ["kesal", "sangat kesal"],
            "Takut": ["cemas"],
            "Sedih": ["sedih"]
        ]

        let matches = EmotionMatcher.suggestions(
            for: "Aku sangat kesal, cemas, dan sedih",
            emotions: emotions,
            keywords: keywords,
            limit: 2
        )

        #expect(matches.map(\.label) == ["Marah", "Takut"])
    }

    @Test("Returns no suggestion for blank input")
    func rejectsBlankInput() {
        let matches = EmotionMatcher.suggestions(
            for: "   ",
            emotions: emotions,
            keywords: ["Marah": ["marah"]]
        )

        #expect(matches.isEmpty)
    }
}
