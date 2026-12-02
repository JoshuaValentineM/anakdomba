//
//  SaveSummaryView.swift
//  AnakDomba
//
//  Summary sheet shown after a reflection is saved.
//

import SwiftUI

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
