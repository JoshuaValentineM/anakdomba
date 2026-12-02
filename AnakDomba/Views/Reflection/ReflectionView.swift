//
//  ReflectionView.swift
//  AnakDomba
//
//  Created by Joshua Valentine Manik on 10/04/26.
//

import SwiftUI
import SwiftData
import OSLog

extension Notification.Name {
    static let reflectionDidSave = Notification.Name("reflectionDidSave")
}

private let emotionsList: [Emotion] = [
    Emotion(emoji: "😡", label: "Marah", color: .red),
    Emotion(emoji: "🤔", label: "Ragu", color: .purple),
    Emotion(emoji: "😰", label: "Takut", color: .teal),
    Emotion(emoji: "☹️", label: "Sedih", color: .blue),
    Emotion(emoji: "😊", label: "Senang", color: .yellow),
    Emotion(emoji: "🤢", label: "Jijik", color: .green),
    Emotion(emoji: "😲", label: "Terkejut", color: .orange)
]

struct ReflectionView: View {
    private static let logger = Logger(
        subsystem: Bundle.main.bundleIdentifier ?? "com.joshuamanik.anakdomba",
        category: "Reflection"
    )

    let selectedEmotion: Emotion
    var initialReviewText: String? = nil
    var existingReflection: UserReflection? = nil
    var onCloseToHome: (() -> Void)? = nil
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @AppStorage(ReminderStorage.hasPromptedAfterFirstSaveKey) private var hasPromptedForReminder = false
    @AppStorage(ReminderStorage.isEnabledKey) private var remindersEnabled = false
    @AppStorage(ReminderStorage.hourKey) private var reminderHour = 8
    @AppStorage(ReminderStorage.minuteKey) private var reminderMinute = 0
    
    @State private var presenceText: String = ""
    @State private var gratitudeText: String = ""
    @State private var reviewText: String = ""
    @State private var verseReflectionText: String = ""
    @State private var songReflectionText: String = ""
    @State private var actionText: String = ""
    
    @State private var selectedVerse: Verse?
    @State private var songs: [Song] = []
    @State private var showDiscardAlert = false
    @State private var showSaveModal = false
    @State private var savedReflection: UserReflection?
    @State private var isEditingMode: Bool = false
    @State private var currentStep: Int = 0
    @State private var showReminderOffer = false
    @State private var reminderTime = Calendar.current.date(from: DateComponents(hour: 8, minute: 0)) ?? Date()
    @State private var reminderMessage: String?
    @State private var showSaveError = false
    @State private var saveErrorMessage = ""
    @State private var initialDraft = ReflectionDraft()
    @State private var hasInitializedDraft = false

    private var currentDraft: ReflectionDraft {
        ReflectionDraft(
            presenceText: presenceText,
            gratitudeText: gratitudeText,
            reviewText: reviewText,
            verseReflectionText: verseReflectionText,
            songReflectionText: songReflectionText,
            actionText: actionText
        )
    }
    
    private var hasChanges: Bool {
        hasInitializedDraft && currentDraft != initialDraft
    }
    
    private func displayedSongs(from allSongs: [Song], preferredSong: Song? = nil) -> [Song] {
        guard !allSongs.isEmpty else { return [] }
        
        if let preferredSong {
            let remainingSongs = allSongs.filter { $0 != preferredSong }.shuffled()
            return [preferredSong] + Array(remainingSongs.prefix(2))
        }
        
        return Array(allSongs.shuffled().prefix(3))
    }
    
    private func presentSaveError(_ message: String) {
        saveErrorMessage = message
        showSaveError = true
    }

    private func saveReflection() {
        guard let verse = selectedVerse else {
            presentSaveError("Ayat refleksi belum siap. Tunggu sebentar lalu coba lagi.")
            return
        }

        guard let song = songs.first else {
            presentSaveError("Lagu refleksi belum siap. Tunggu sebentar lalu coba lagi.")
            return
        }
        
        if isEditingMode, let existing = savedReflection {
            existing.gratitudeText = gratitudeText
            existing.reviewText = reviewText
            existing.verseReflectionText = verseReflectionText
            existing.songReflectionText = songReflectionText
            existing.actionText = actionText
            existing.verseReference = verse.reference
            existing.verseText = verse.text
            existing.songTitle = song.title
            existing.songArtist = song.artist
            existing.updatedAt = .now
            do {
                try modelContext.save()
                savedReflection = existing
                initialDraft = currentDraft
                showReminderOffer = false
                NotificationCenter.default.post(name: .reflectionDidSave, object: nil)
                showSaveModal = true
            } catch {
                modelContext.rollback()
                Self.logger.error("Unable to update a reflection: \(error.localizedDescription, privacy: .private(mask: .hash))")
                presentSaveError("Perubahan belum dapat disimpan. Periksa koneksi iCloud dan coba lagi.")
            }
        } else {
            let reflection = UserReflection(
                emotionLabel: selectedEmotion.label,
                emotionEmoji: selectedEmotion.emoji,
                verseReference: verse.reference,
                verseText: verse.text,
                songTitle: song.title,
                songArtist: song.artist,
                presenceText: presenceText,
                gratitudeText: gratitudeText,
                reviewText: reviewText,
                verseReflectionText: verseReflectionText,
                songReflectionText: songReflectionText,
                actionText: actionText
            )
            modelContext.insert(reflection)
            do {
                try modelContext.save()
                savedReflection = reflection
                isEditingMode = true
                initialDraft = currentDraft
                showReminderOffer = !hasPromptedForReminder && !remindersEnabled
                hasPromptedForReminder = true
                syncReminderDateFromStorage()
                NotificationCenter.default.post(name: .reflectionDidSave, object: nil)
                showSaveModal = true
            } catch {
                modelContext.rollback()
                Self.logger.error("Unable to save a reflection: \(error.localizedDescription, privacy: .private(mask: .hash))")
                presentSaveError("Refleksi belum dapat disimpan. Periksa koneksi iCloud dan coba lagi.")
            }
        }
    }
    
    private func closeToHome() {
        showSaveModal = false
        if let onCloseToHome {
            onCloseToHome()
        } else {
            dismiss()
        }
    }

    private func handleBack() {
        if hasChanges {
            showDiscardAlert = true
        } else {
            dismiss()
        }
    }

    private func initializeDraft() {
        guard !hasInitializedDraft else { return }

        if let existing = existingReflection {
            isEditingMode = true
            presenceText = existing.presenceText
            gratitudeText = existing.gratitudeText
            reviewText = existing.reviewText
            verseReflectionText = existing.verseReflectionText
            songReflectionText = existing.songReflectionText
            actionText = existing.actionText
            savedReflection = existing

            if let matchedEmotion = emotionsList.first(where: { $0.label == existing.emotionLabel }) {
                let content = emotionContents[matchedEmotion.label]
                selectedVerse = content?.verses.first { $0.reference == existing.verseReference } ?? content?.verses.randomElement()

                let savedSong = content?.songs.first {
                    $0.title == existing.songTitle && $0.artist == existing.songArtist
                } ?? Song(
                    title: existing.songTitle,
                    artist: existing.songArtist,
                    category: .devotional,
                    themes: [],
                    sourceStatus: .needsReview
                )

                songs = displayedSongs(from: content?.songs ?? [], preferredSong: savedSong)
            }

            initialDraft = currentDraft
        } else {
            guard let content = emotionContents[selectedEmotion.label] else {
                presentSaveError("Konten untuk perasaan ini belum tersedia. Silakan kembali dan pilih perasaan lain.")
                return
            }
            selectedVerse = content.verses.randomElement()
            songs = displayedSongs(from: content.songs)
            presenceText = content.getPresenceText()
            initialDraft = currentDraft
            reviewText = initialReviewText?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        }

        hasInitializedDraft = true
    }
    
    private func syncReminderDateFromStorage() {
        reminderTime = Calendar.current.date(
            from: DateComponents(hour: reminderHour, minute: reminderMinute)
        ) ?? reminderTime
    }
    
    private func enableReminderFromSummary() async {
        let components = Calendar.current.dateComponents([.hour, .minute], from: reminderTime)
        reminderHour = components.hour ?? reminderHour
        reminderMinute = components.minute ?? reminderMinute
        reminderMessage = nil
        
        do {
            let status = await ReminderScheduler.authorizationStatus()
            let granted: Bool
            
            if status == .authorized || status == .provisional {
                granted = true
            } else if status == .denied {
                granted = false
            } else {
                granted = try await ReminderScheduler.requestAuthorization()
            }
            
            guard granted else {
                remindersEnabled = false
                reminderMessage = "Izin notifikasi belum diberikan."
                return
            }
            
            try await ReminderScheduler.scheduleDailyReminder(
                hour: reminderHour,
                minute: reminderMinute
            )
            remindersEnabled = true
            showReminderOffer = false
            reminderMessage = "Pengingat harian sudah dijadwalkan."
        } catch {
            remindersEnabled = false
            reminderMessage = "Pengingat gagal dijadwalkan."
        }
    }
    
    private var emotionAccent: Color {
        selectedEmotion.color
    }
    
    private var pageTintOpacity: Double {
        colorScheme == .dark ? 0.5 : 0.2
    }

    private var usesExpandedLayout: Bool {
        horizontalSizeClass == .regular
    }
    
    var body: some View {
        Group {
            if usesExpandedLayout {
                ReflectionPadLayout(
                    emotion: selectedEmotion,
                    selectedVerse: selectedVerse,
                    songs: songs,
                    presenceText: $presenceText,
                    gratitudeText: $gratitudeText,
                    reviewText: $reviewText,
                    verseReflectionText: $verseReflectionText,
                    actionText: $actionText,
                    accentColor: emotionAccent,
                    currentStep: $currentStep
                )
            } else {
                compactLayout
            }
        }
        .background {
            ZStack {
                Color(uiColor: .systemBackground)
                LinearGradient(
                    colors: [
                        emotionAccent.opacity(pageTintOpacity),
                        Color.clear
                    ],
                    startPoint: .top,
                    endPoint: .center
                )
            }
            .ignoresSafeArea()
        }
        .navigationTitle("Refleksi")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .tabBar)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button(action: handleBack) {
                    Label("Kembali", systemImage: "chevron.left")
                        .font(.headline)
                        .labelStyle(.iconOnly)
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button("Simpan", action: saveReflection)
            }
        }
        .alert("Apakah kamu yakin ingin keluar?", isPresented: $showDiscardAlert) {
            Button("Tidak", role: .cancel) {}
            Button("Keluar", role: .destructive) {
                dismiss()
            }
        } message: {
            Text("Perubahan kamu tidak akan tersimpan jika kamu keluar sebelum menyimpan data.")
        }
        .alert("Refleksi belum tersimpan", isPresented: $showSaveError) {
        } message: {
            Text(saveErrorMessage)
        }
        .sheet(isPresented: $showSaveModal) {
            SaveSummaryView(
                emotion: selectedEmotion,
                verseReference: savedReflection?.verseReference ?? selectedVerse?.reference ?? "",
                actionText: actionText,
                showReminderOffer: showReminderOffer,
                reminderTime: $reminderTime,
                reminderMessage: reminderMessage,
                onEnableReminder: {
                    Task {
                        await enableReminderFromSummary()
                    }
                },
                onClose: closeToHome,
                onContinue: {
                    showSaveModal = false
                }
            )
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
        }
        .onAppear(perform: initializeDraft)
    }

    private var compactLayout: some View {
        let sectionTitleContentSpacing: CGFloat = 12
        let sectionBlockSpacing: CGFloat = 16
        
        return VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: sectionBlockSpacing) {
                    if let verse = selectedVerse {
                        VStack(alignment: .leading, spacing: sectionTitleContentSpacing) {
                            Text("Ayat Alkitab")
                                .font(.title2)
                                .bold()
                            VerseCard(verse: verse, accentColor: emotionAccent)
                        }
                    }
                    
                    if !songs.isEmpty {
                        VStack(alignment: .leading, spacing: sectionTitleContentSpacing) {
                            Text("Lagu Rohani")
                                .font(.title2)
                                .bold()
                            SongCarousel(songs: songs, accentColor: emotionAccent)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: sectionTitleContentSpacing) {
                        HStack {
                            Text("Refleksi atas Perasaan \(selectedEmotion.label)ku")
                                .font(.title2)
                                .bold()
                            
                            Spacer()
                        }
                        
                        WizardStepView(
                            step: currentStep,
                            emotion: selectedEmotion,
                            presenceText: $presenceText,
                            gratitudeText: $gratitudeText,
                            reviewText: $reviewText,
                            verseReflectionText: $verseReflectionText,
                            songReflectionText: $songReflectionText,
                            actionText: $actionText,
                            accentColor: emotionAccent,
                            currentStep: $currentStep,
                            onSave: { saveReflection() }
                        )
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)
            }
        }
    }
}

#Preview {
    NavigationStack {
        ReflectionView(selectedEmotion: Emotion(emoji: "😡", label: "Marah", color: .red))
            .preferredColorScheme(.dark)
    }
}
