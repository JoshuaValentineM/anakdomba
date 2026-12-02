//
//  ReflectionContentCards.swift
//  AnakDomba
//
//  Verse and song cards shown on the reflection screen.
//

import SwiftUI

struct VerseCard: View {
    let verse: Verse
    let accentColor: Color
    
    @Environment(\.colorScheme) private var colorScheme
    
    var body: some View {
        return VStack(alignment: .leading, spacing: 10) {
            Text(verse.reference)
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("\"\(verse.text)\"")
                .font(.body)
                .fontDesign(.serif)
            
            Text(verse.prompt)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Text(verse.translation.attribution)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(AppTheme.cardBackground(for: colorScheme))
            RoundedRectangle(cornerRadius: 16)
                .fill(AppTheme.emotionAccentTint(accentColor: accentColor, scheme: colorScheme))
        }
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(AppTheme.cardStroke(for: colorScheme), lineWidth: 1)
        )
    }
}

struct SongCard: View {
    let song: Song
    let accentColor: Color
    
    @Environment(\.colorScheme) private var colorScheme
    
    var body: some View {
        return HStack(spacing: 16) {
            RoundedRectangle(cornerRadius: 8)
                .fill(colorScheme == .dark ? accentColor.opacity(0.35) : accentColor.opacity(0.28))
                .frame(width: 50, height: 50)
                .overlay(
                    Image(systemName: "music.note")
                        .foregroundStyle(colorScheme == .dark ? Color.white : Color.primary)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(song.title)
                    .font(.headline)
                Text(song.artist)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(AppTheme.cardBackground(for: colorScheme))
            RoundedRectangle(cornerRadius: 16)
                .fill(AppTheme.emotionAccentTint(accentColor: accentColor, scheme: colorScheme))
        }
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(AppTheme.cardStroke(for: colorScheme), lineWidth: 1)
        )
    }
}

struct SongCarousel: View {
    let songs: [Song]
    let accentColor: Color
    
    var body: some View {
        TabView {
            ForEach(Array(songs.enumerated()), id: \.offset) { _, song in
                VStack(spacing: 0) {
                    SongCard(song: song, accentColor: accentColor)
                    Spacer(minLength: 0)
                }
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .automatic))
        .frame(height: 100)
    }
}
