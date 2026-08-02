import Foundation
import SwiftData
import Testing
@testable import AnakDomba

@Suite("Persistence and export")
@MainActor
struct PersistenceAndExportTests {
    @Test("A reflection can be stored and fetched in the app schema")
    func persistenceSmokeTest() throws {
        let schema = Schema([UserReflection.self])
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: schema, configurations: [configuration])
        let context = ModelContext(container)
        let reflection = UserReflection(emotionLabel: "Senang", presenceText: "Damai")

        context.insert(reflection)
        try context.save()

        let stored = try context.fetch(FetchDescriptor<UserReflection>())
        #expect(stored.count == 1)
        #expect(stored.first?.emotionLabel == "Senang")
        #expect(stored.first?.presenceText == "Damai")
    }

    @Test("Export records preserve every user-owned reflection field")
    func exportRecordMapping() {
        let id = UUID()
        let createdAt = Date(timeIntervalSince1970: 1_700_000_000)
        let updatedAt = Date(timeIntervalSince1970: 1_700_000_100)
        let reflection = UserReflection(
            id: id,
            emotionLabel: "Sedih",
            emotionEmoji: "☹️",
            verseReference: "Mazmur 34:19",
            verseText: "Tuhan dekat kepada orang-orang yang patah hati.",
            songTitle: "Pengharapan",
            songArtist: "Anak Domba",
            presenceText: "Aku hadir",
            gratitudeText: "Aku bersyukur",
            reviewText: "Aku belajar",
            verseReflectionText: "Aku tidak sendiri",
            songReflectionText: "Aku dikuatkan",
            actionText: "Aku akan berdoa",
            createdAt: createdAt,
            updatedAt: updatedAt
        )

        let record = ReflectionExportRecord(reflection: reflection)

        #expect(record.id == id)
        #expect(record.emotionLabel == "Sedih")
        #expect(record.emotionEmoji == "☹️")
        #expect(record.verseReference == "Mazmur 34:19")
        #expect(record.verseText == "Tuhan dekat kepada orang-orang yang patah hati.")
        #expect(record.songTitle == "Pengharapan")
        #expect(record.songArtist == "Anak Domba")
        #expect(record.presenceText == "Aku hadir")
        #expect(record.gratitudeText == "Aku bersyukur")
        #expect(record.reviewText == "Aku belajar")
        #expect(record.verseReflectionText == "Aku tidak sendiri")
        #expect(record.songReflectionText == "Aku dikuatkan")
        #expect(record.actionText == "Aku akan berdoa")
        #expect(record.createdAt == createdAt)
        #expect(record.updatedAt == updatedAt)
    }
}
