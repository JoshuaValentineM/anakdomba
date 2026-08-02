//
//  HistoryView.swift
//  AnakDomba
//
//  Created by Joshua Valentine Manik on 18/04/26.
//

import SwiftUI
import SwiftData
import OSLog

private func emotionColor(for label: String) -> Color {
    switch label {
    case "Senang": return .yellow
    case "Sedih": return .blue
    case "Marah": return .red
    case "Jijik": return .green
    case "Ragu": return .purple
    case "Terkejut": return .orange
    case "Takut": return .teal
    default: return .blue
    }
}

struct HistoryView: View {
    private static let logger = Logger(
        subsystem: Bundle.main.bundleIdentifier ?? "com.joshuamanik.anakdomba",
        category: "History"
    )

    @Environment(\.modelContext) private var modelContext
    @Environment(\.colorScheme) private var colorScheme
    @Query(sort: \UserReflection.createdAt, order: .reverse) private var reflections: [UserReflection]
    @State private var selectedFilter: String? = nil
    @State private var selectedReflection: UserReflection?
    @State private var navigateToReflection = false
    @State private var reflectionToDelete: UserReflection?
    @State private var showDeleteAlert = false
    @State private var showDataError = false
    @State private var dataErrorMessage = ""
    
    func deleteReflection(_ reflection: UserReflection) {
        reflectionToDelete = reflection
        showDeleteAlert = true
    }
    
    func confirmDelete() {
        guard let reflection = reflectionToDelete else { return }
        modelContext.delete(reflection)
        do {
            try modelContext.save()
        } catch {
            modelContext.rollback()
            Self.logger.error("Unable to delete a reflection: \(error.localizedDescription, privacy: .private(mask: .hash))")
            dataErrorMessage = "Refleksi belum dapat dihapus. Periksa koneksi iCloud dan coba lagi."
            showDataError = true
        }
        reflectionToDelete = nil
    }
    
    var body: some View {
        VStack(spacing: 0) {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        FilterChip(label: "Semua", isSelected: selectedFilter == nil, accentColor: .blue) {
                            selectedFilter = nil
                        }
                        
                        ForEach(["Senang", "Sedih", "Marah", "Jijik", "Ragu", "Terkejut", "Takut"], id: \.self) { emotion in
                            FilterChip(
                                label: emotion,
                                isSelected: selectedFilter == emotion,
                                accentColor: emotionColor(for: emotion)
                            ) {
                                selectedFilter = emotion
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                }
                
                if reflectionsToShow.isEmpty {
                    VStack(spacing: 16) {
                        Spacer()
                        Image(systemName: "clock")
                            .font(.largeTitle)
                            .foregroundColor(.secondary)
                        Text("Belum ada refleksi")
                            .font(.headline)
                        Spacer()
                    }
                } else {
                    List {
                        ForEach(reflectionsToShow) { reflection in
                            Button {
                                selectedReflection = reflection
                                navigateToReflection = true
                            } label: {
                                HistoryCardView(reflection: reflection)
                            }
                                .buttonStyle(.plain)
                                .listRowBackground(Color.clear)
                                .listRowSeparator(.hidden)
                                .swipeActions(edge: .leading, allowsFullSwipe: true) {
                                    Button {
                                        selectedReflection = reflection
                                        navigateToReflection = true
                                    } label: {
                                        Label("Lihat", systemImage: "eye")
                                    }
                                    .tint(.blue)
                                }
                                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                    Button(role: .destructive) {
                                        deleteReflection(reflection)
                                    } label: {
                                        Label("Hapus", systemImage: "trash")
                                    }
                                }
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                    .background(Color.clear)
                }
        }
        .background(AppTheme.baseBackground(for: colorScheme))
        .navigationTitle("Riwayat")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateToReflection) {
            if let reflection = selectedReflection {
                ReflectionView(
                    selectedEmotion: Emotion(
                        emoji: reflection.emotionEmoji,
                        label: reflection.emotionLabel,
                        color: emotionColor(for: reflection.emotionLabel)
                    ),
                    existingReflection: reflection
                )
            }
        }
        .alert("Hapus Refleksi?", isPresented: $showDeleteAlert) {
            Button("Batal", role: .cancel) {
                reflectionToDelete = nil
            }
            Button("Hapus", role: .destructive) {
                confirmDelete()
            }
        } message: {
            Text("Refleksi ini akan dihapus secara permanen.")
        }
        .alert("Perubahan belum tersimpan", isPresented: $showDataError) {
        } message: {
            Text(dataErrorMessage)
        }
    }
    
    var reflectionsToShow: [UserReflection] {
        if let filter = selectedFilter {
            return reflections.filter { $0.emotionLabel == filter }
        }
        return reflections
    }
}

struct FilterChip: View {
    @Environment(\.colorScheme) private var colorScheme
    let label: String
    let isSelected: Bool
    let accentColor: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(isSelected ? AppTheme.inverseText(for: colorScheme) : .primary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? AppTheme.chipSelectedBackground(accentColor: accentColor, scheme: colorScheme) : AppTheme.chipBackground(for: colorScheme))
                .cornerRadius(20)
        }
    }
}

struct HistoryCardView: View {
    @Environment(\.colorScheme) private var colorScheme
    let reflection: UserReflection
    
    var cardColor: Color {
        switch reflection.emotionLabel {
        case "Senang": return AppTheme.historyCardTint(accentColor: .yellow, scheme: colorScheme)
        case "Sedih": return AppTheme.historyCardTint(accentColor: .blue, scheme: colorScheme)
        case "Marah": return AppTheme.historyCardTint(accentColor: .red, scheme: colorScheme)
        case "Jijik": return AppTheme.historyCardTint(accentColor: .green, scheme: colorScheme)
        case "Ragu": return AppTheme.historyCardTint(accentColor: .purple, scheme: colorScheme)
        case "Terkejut": return AppTheme.historyCardTint(accentColor: .orange, scheme: colorScheme)
        case "Takut": return AppTheme.historyCardTint(accentColor: .teal, scheme: colorScheme)
        default: return AppTheme.historyCardTint(accentColor: .blue, scheme: colorScheme)
        }
    }
    
    private var previewText: String {
        let actionText = reflection.actionText.trimmingCharacters(in: .whitespacesAndNewlines)
        let reviewText = reflection.reviewText.trimmingCharacters(in: .whitespacesAndNewlines)
        
        if !actionText.isEmpty {
            return actionText
        }
        
        if !reviewText.isEmpty {
            return reviewText
        }
        
        return "Refleksi pribadi tersimpan."
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(reflection.emotionEmoji)
                    .font(.title3)
                Text(reflection.emotionLabel)
                    .font(.headline)
                Spacer()
                Text(reflection.createdAt.formatted(date: .abbreviated, time: .omitted))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Text(previewText)
                .font(.body)
                .lineLimit(2)
            
            Text(reflection.verseReference)
                .font(.caption)
                .foregroundColor(.secondary)
            
            HStack {
                Spacer()
                Text("Baca →").font(.caption).foregroundColor(.secondary)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(AppTheme.historyCardBase(for: colorScheme))
            RoundedRectangle(cornerRadius: 16)
                .fill(cardColor)
        }
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(AppTheme.cardStroke(for: colorScheme), lineWidth: 1)
        )
    }
}
