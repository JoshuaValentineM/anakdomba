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

// MARK: - Subcomponents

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

struct SaveSummaryView: View {
    let emotion: Emotion
    let verseReference: String
    let actionText: String
    let showReminderOffer: Bool
    @Binding var reminderTime: Date
    let reminderMessage: String?
    let onEnableReminder: () -> Void
    let onClose: () -> Void
    let onContinue: () -> Void
    
    @Environment(\.colorScheme) private var colorScheme
    
    private var actionSummary: String {
        let trimmed = actionText.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? "Kamu bisa kembali menuliskan langkah kecilmu saat sudah siap." : trimmed
    }
    
    var body: some View {
        VStack(spacing: 18) {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack(spacing: 12) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.title)
                            .foregroundStyle(.green)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Refleksimu tersimpan")
                                .font(.title2)
                                .bold()
                            Text("Catatan ini tetap pribadi di riwayatmu.")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                    
                    SummaryRow(
                        title: "Perasaan",
                        value: "\(emotion.emoji) \(emotion.label)"
                    )
                    
                    SummaryRow(
                        title: "Referensi firman",
                        value: verseReference.isEmpty ? "Belum tersedia" : verseReference
                    )
                    
                    SummaryRow(
                        title: "Langkah berikutnya",
                        value: actionSummary
                    )
                    
                    if showReminderOffer {
                        VStack(alignment: .leading, spacing: 12) {
                            Label("Mau diingatkan besok?", systemImage: "bell.badge")
                                .font(.headline)
                            
                            Text("Pilih waktu yang tenang untuk kembali mengambil beberapa menit bersama Tuhan.")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            
                            DatePicker("Waktu", selection: $reminderTime, displayedComponents: .hourAndMinute)
                            
                            Button {
                                onEnableReminder()
                            } label: {
                                Label("Aktifkan Pengingat", systemImage: "bell")
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(AppTheme.primaryButtonTint(for: emotion, scheme: colorScheme))
                        }
                        .padding(16)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(AppTheme.cardElevatedBackground(for: colorScheme))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(AppTheme.cardStroke(for: colorScheme), lineWidth: 1)
                        )
                    }
                    
                    if let reminderMessage {
                        Text(reminderMessage)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(20)
            }
            
            VStack(spacing: 10) {
                PrimaryButton(
                    title: "Tutup Refleksi",
                    isEnabled: true,
                    color: AppTheme.primaryButtonTint(for: emotion, scheme: colorScheme)
                ) {
                    onClose()
                }
                .frame(maxWidth: .infinity)
                
                Button("Lanjutkan Refleksi") {
                    onContinue()
                }
                .font(.headline)
                .foregroundStyle(.secondary)
                .padding(.vertical, 10)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 12)
        }
        .background(AppTheme.baseBackground(for: colorScheme))
    }
}

private struct SummaryRow: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
                .textCase(.uppercase)
            
            Text(value)
                .font(.body)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

struct WizardStepView: View {
    let step: Int
    let emotion: Emotion
    
    @Binding var presenceText: String
    @Binding var gratitudeText: String
    @Binding var reviewText: String
    @Binding var verseReflectionText: String
    @Binding var songReflectionText: String
    @Binding var actionText: String
    let accentColor: Color
    
    @Environment(\.colorScheme) private var colorScheme
    @ScaledMetric(relativeTo: .body) private var stepContentMinHeight: CGFloat = 150
    @ScaledMetric(relativeTo: .body) private var stepContentMaxHeight: CGFloat = 150
    
    @Binding var currentStep: Int
    let onSave: () -> Void
    
    private let swipeThreshold: CGFloat = 50
    
    private var emotionSections: [ReflectionSection] {
        emotionContents[emotion.label]?.sections ?? []
    }
    
    private var displayedSections: [ReflectionSection] {
        emotionSections.filter { $0.title != "Pengakuan Diri" }
    }
    
    private var stepTitles: [String] {
        ["Saat Teduh"] + displayedSections.map(\.title)
    }
    
    private func placeholder(forSectionAt index: Int, fallback: String) -> String {
        guard displayedSections.indices.contains(index) else {
            return fallback
        }
        
        let placeholder = displayedSections[index].placeholder.trimmingCharacters(in: .whitespacesAndNewlines)
        return placeholder.isEmpty ? fallback : placeholder
    }
    
    private var stepProgress: Double {
        guard !stepTitles.isEmpty else { return 0 }
        return Double(step + 1) / Double(stepTitles.count)
    }
    
    private func handleSwipe(_ value: DragGesture.Value) {
        let horizontalDistance = value.translation.width
        let verticalDistance = value.translation.height
        
        guard abs(horizontalDistance) > abs(verticalDistance),
              abs(horizontalDistance) > swipeThreshold else {
            return
        }
        
        if horizontalDistance < 0, currentStep < stepTitles.count - 1 {
            withAnimation(.easeInOut(duration: 0.2)) {
                currentStep += 1
            }
        } else if horizontalDistance > 0, currentStep > 0 {
            withAnimation(.easeInOut(duration: 0.2)) {
                currentStep -= 1
            }
        }
    }
    
    var body: some View {
        VStack(spacing: 12) {
            // Step Title (no animation)
            HStack {
                Spacer()
                Text("\(stepTitles[step])")
                    .font(.title2)
                    .bold()
                Spacer()
            }
            
            // Step Progress Bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(AppTheme.cardStroke(for: colorScheme))
                    
                    Capsule()
                        .fill(accentColor.opacity(0.9))
                        .frame(width: geometry.size.width * stepProgress)
                }
            }
            .frame(height: 8)
            .accessibilityLabel("Progress refleksi")
            .accessibilityValue("\(step + 1) dari \(stepTitles.count)")
            
            ScrollView(.vertical, showsIndicators: true) {
                stepContent
                    .frame(maxWidth: .infinity, alignment: .topLeading)
            }
            .frame(
                minHeight: stepContentMinHeight,
                maxHeight: stepContentMaxHeight,
                alignment: .top
            )
            .scrollBounceBehavior(.basedOnSize)
            
            navigationButtons
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(AppTheme.cardElevatedBackground(for: colorScheme))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(AppTheme.cardStroke(for: colorScheme), lineWidth: 1)
        )
        .contentShape(RoundedRectangle(cornerRadius: 12))
        .simultaneousGesture(
            DragGesture(minimumDistance: 20)
                .onEnded(handleSwipe)
        )
        
    }
    
    @ViewBuilder
    var stepContent: some View {
        switch step {
        case 0: // Kehadiran (Display only - Template)
            VStack(alignment: .leading, spacing: 8) {
                Text(presenceText.isEmpty ? "Tuhan, saat ini aku mengambil waktu sejenak untuk hadir di hadapan-Mu dan menyadari kehadiran-Mu yang tenang di ruangan ini." : presenceText)
                    .font(.body)
                    .fontDesign(.serif)
                    .foregroundColor(.primary)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(AppTheme.cardBackground(for: colorScheme))
                    )
            }
            
        case 1: // SYUKUR
            WizardTextEditor(
                text: $gratitudeText,
                placeholder: placeholder(forSectionAt: 0, fallback: "Tulis hal yang disyukuri..."),
                accentColor: accentColor
            )
            
        case 2: // Refleksi Diri
            WizardTextEditor(
                text: $reviewText,
                placeholder: placeholder(forSectionAt: 1, fallback: "Apa yang membuatmu merasa \(emotion.label.lowercased())?"),
                accentColor: accentColor
            )
            
        case 3: // Refleksi Ayat
            WizardTextEditor(
                text: $verseReflectionText,
                placeholder: placeholder(forSectionAt: 2, fallback: "Apa yang diajarkan ayat ini padamu?"),
                accentColor: accentColor
            )
            
        case 4: // Resolusi
            WizardTextEditor(
                text: $actionText,
                placeholder: placeholder(forSectionAt: 3, fallback: "Langkah konkret apa yang akan kamu lakukan?"),
                accentColor: accentColor
            )
            
        default:
            EmptyView()
        }
    }
    
    var navigationButtons: some View {
        HStack(spacing: 16) {
            // Back Button - Same style as next
            if step > 0 {
                Button {
                    currentStep -= 1
                } label: {
                    Text("Sebelumnya")
                        .font(.headline)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .adaptiveGlassEffect(in: Capsule())
                        .foregroundColor(.primary)
                }
            }
            
            Spacer()
            
            // Next Button - Glass effect (no Simpan, already in toolbar)
            if step < stepTitles.count - 1 {
                Button {
                    currentStep += 1
                } label: {
                    Text("Selanjutnya")
                        .font(.headline)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .adaptiveGlassEffect(in: Capsule())
                        .foregroundColor(.primary)
                }
            }
        }
        .padding(.top, 4)
    }
}

struct WizardTextEditor: View {
    @Binding var text: String
    let placeholder: String
    let accentColor: Color
    var minimumHeight: CGFloat? = nil
    var showsPencilHint = false
    
    @Environment(\.colorScheme) private var colorScheme
    @ScaledMetric(relativeTo: .body) private var editorHeight: CGFloat = 150
    
    private var resolvedHeight: CGFloat {
        max(editorHeight, minimumHeight ?? 0)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if showsPencilHint {
                Label("Tulis dengan Apple Pencil atau keyboard.", systemImage: "applepencil.tip")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            TextEditor(text: $text)
                .scrollContentBackground(.hidden)
                .font(.body)
                .fontDesign(.serif)
                .textInputAutocapitalization(.sentences)
                .frame(minHeight: resolvedHeight, alignment: .top)
                .padding(8)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(AppTheme.cardBackground(for: colorScheme))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(AppTheme.cardStroke(for: colorScheme), lineWidth: 1)
                )
                .overlay(
                    Group {
                        if text.isEmpty {
                            Text(placeholder)
                                .font(.body)
                                .fontDesign(.serif)
                                .foregroundColor(.secondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 16)
                                .allowsHitTesting(false)
                        }
                    },
                    alignment: .topLeading
                )
        }
    }
}

#Preview {
    NavigationStack {
        ReflectionView(selectedEmotion: Emotion(emoji: "😡", label: "Marah", color: .red))
            .preferredColorScheme(.dark)
    }
}
