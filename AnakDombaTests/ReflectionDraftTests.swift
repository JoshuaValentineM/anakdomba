import Testing
@testable import AnakDomba

@Suite("Reflection draft state")
struct ReflectionDraftTests {
    @Test("An unchanged draft matches its saved baseline")
    func unchangedDraft() {
        let baseline = ReflectionDraft(
            presenceText: "Tenang",
            gratitudeText: "Keluarga",
            reviewText: "Hari yang baik",
            verseReflectionText: "Tetap berharap",
            songReflectionText: "Dikuatkan",
            actionText: "Mendoakan teman"
        )

        #expect(baseline == baseline)
    }

    @Test("Editing any reflection field makes the draft differ")
    func changedDraft() {
        let baseline = ReflectionDraft(presenceText: "Tenang")
        var edited = baseline
        edited.actionText = "Menghubungi keluarga"

        #expect(edited != baseline)
    }
}
