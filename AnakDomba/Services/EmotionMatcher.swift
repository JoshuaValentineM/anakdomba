//
//  EmotionMatcher.swift
//  AnakDomba
//

import Foundation

enum EmotionMatcher {
    static func suggestions(
        for text: String,
        emotions: [Emotion],
        keywords: [String: [String]],
        limit: Int = 3
    ) -> [Emotion] {
        let inputTokens = tokens(in: text)
        guard !inputTokens.isEmpty else { return [] }

        let matches = emotions.enumerated().compactMap { index, emotion -> Match? in
            let emotionKeywords = keywords[emotion.label] ?? []
            let uniqueKeywordTokens = Dictionary(
                emotionKeywords.map { (tokens(in: $0), true) },
                uniquingKeysWith: { first, _ in first }
            ).keys
            let score = uniqueKeywordTokens.count { contains($0, in: inputTokens) }

            guard score > 0 else { return nil }
            return Match(emotion: emotion, score: score, originalIndex: index)
        }

        return matches
            .sorted {
                if $0.score == $1.score {
                    $0.originalIndex < $1.originalIndex
                } else {
                    $0.score > $1.score
                }
            }
            .prefix(limit)
            .map(\.emotion)
    }

    private struct Match {
        let emotion: Emotion
        let score: Int
        let originalIndex: Int
    }

    private static func tokens(in text: String) -> [String] {
        text
            .folding(options: [.caseInsensitive, .diacriticInsensitive], locale: .current)
            .split { !$0.isLetter && !$0.isNumber }
            .map(String.init)
    }

    private static func contains(_ keyword: [String], in input: [String]) -> Bool {
        guard !keyword.isEmpty, keyword.count <= input.count else { return false }

        if keyword.count == 1 {
            return input.contains(keyword[0])
        }

        for startIndex in 0...(input.count - keyword.count) {
            if Array(input[startIndex..<(startIndex + keyword.count)]) == keyword {
                return true
            }
        }

        return false
    }
}
