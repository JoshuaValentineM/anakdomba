//
//  SettingsView.swift
//  AnakDomba
//
//  Created by OpenAI on 18/06/26.
//

import CloudKit
import SwiftData
import SwiftUI
import UniformTypeIdentifiers
import UserNotifications

struct SettingsView: View {
    private static let privacyPolicyURL = URL(string: "https://joshuavalentinem.github.io/anakdomba/privacy/")!
    private static let supportURL = URL(string: "https://joshuavalentinem.github.io/anakdomba/support/")!

    @AppStorage(ReminderStorage.isEnabledKey) private var remindersEnabled = false
    @AppStorage(ReminderStorage.hourKey) private var reminderHour = 8
    @AppStorage(ReminderStorage.minuteKey) private var reminderMinute = 0
    @AppStorage(ReminderStorage.hasPromptedAfterFirstSaveKey) private var hasPromptedForReminder = false
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.scenePhase) private var scenePhase
    @Query(sort: \UserReflection.createdAt, order: .reverse) private var reflections: [UserReflection]
    @State private var reminderTime = SettingsView.defaultReminderDate
    @State private var notificationStatus: UNAuthorizationStatus = .notDetermined
    @State private var iCloudStatus = "Memeriksa..."
    @State private var statusMessage: String?
    @State private var dataStatusMessage: String?
    @State private var exportDocument: ReflectionExportDocument?
    @State private var isExporting = false
    @State private var showDeleteAllConfirmation = false
    
    private static var defaultReminderDate: Date {
        Calendar.current.date(from: DateComponents(hour: 8, minute: 0)) ?? Date()
    }
    
    var body: some View {
        Form {
            Section {
                Toggle("Pengingat harian", isOn: $remindersEnabled)
                
                DatePicker("Waktu", selection: $reminderTime, displayedComponents: .hourAndMinute)
                    .disabled(!remindersEnabled)
                
                SettingsStatusRow(
                    title: "Izin notifikasi",
                    value: notificationStatusDescription
                )
                
                if let statusMessage {
                    Text(statusMessage)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            } header: {
                Text("Pengingat")
            } footer: {
                Text("Pengingat bersifat lokal di perangkat ini dan dapat dimatikan kapan saja.")
            }
            
            Section {
                SettingsStatusRow(title: "Status iCloud", value: iCloudStatus)
                SettingsStatusRow(title: "Container", value: "iCloud.com.joshuamanik.anakdomba")
            } header: {
                Text("Sinkronisasi")
            } footer: {
                Text("Refleksi pribadi disimpan dengan SwiftData dan disinkronkan melalui iCloud pengguna saat tersedia.")
            }
            
            Section {
                Button(action: prepareExport) {
                    Label("Ekspor Semua Refleksi", systemImage: "square.and.arrow.up")
                }
                .disabled(reflections.isEmpty)

                Button(role: .destructive) {
                    showDeleteAllConfirmation = true
                } label: {
                    Label("Hapus Semua Data", systemImage: "trash")
                }
                .disabled(reflections.isEmpty && !remindersEnabled)
                .confirmationDialog(
                    "Hapus semua data Anak Domba?",
                    isPresented: $showDeleteAllConfirmation,
                    titleVisibility: .visible
                ) {
                    Button("Hapus Semua Data", role: .destructive, action: deleteAllData)
                    Button("Batal", role: .cancel) { }
                } message: {
                    Text("Semua refleksi akan dihapus dari perangkat ini dan penghapusannya dapat tersinkron ke iCloud. Pengingat harian juga akan dimatikan. Tindakan ini tidak dapat dibatalkan.")
                }

                if let dataStatusMessage {
                    Text(dataStatusMessage)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            } header: {
                Text("Data Refleksi")
            } footer: {
                Text("Ekspor membuat arsip JSON yang dapat kamu simpan di Files. Anak Domba tidak mengunggah arsip tersebut ke server pengembang.")
            }

            Section {
                Link(destination: Self.privacyPolicyURL) {
                    Label("Kebijakan Privasi", systemImage: "hand.raised")
                }

                Link(destination: Self.supportURL) {
                    Label("Dukungan", systemImage: "questionmark.circle")
                }

                Text("Tidak ada profil publik, akun aplikasi, iklan, analitik pihak ketiga, atau server backend pada v1.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } header: {
                Text("Privasi dan Dukungan")
            }
            
            Section {
                Text(BibleTranslation.tb1974.attribution)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                
                Text("Lagu rohani ditampilkan sebagai metadata rekomendasi saja: judul dan artis. AnakDomba tidak menyediakan lirik, audio, album art, tautan streaming, atau pemutaran musik.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                
                Text("Refleksi pribadi tetap berada di perangkat dan iCloud pengguna saat sinkronisasi tersedia. Pengingat bersifat opsional dan lokal.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } header: {
                Text("Tentang Konten")
            }
        }
        .navigationTitle("Pengaturan")
        .navigationBarTitleDisplayMode(.inline)
        .fileExporter(
            isPresented: $isExporting,
            document: exportDocument,
            contentType: .json,
            defaultFilename: "Anak-Domba-Reflections"
        ) { result in
            handleExportResult(result)
        }
        .task {
            syncReminderDateFromStorage()
            await refreshStatuses()
        }
        .onChange(of: remindersEnabled) { _, isEnabled in
            Task {
                await handleReminderToggle(isEnabled)
            }
        }
        .onChange(of: reminderTime) { _, newValue in
            let components = Calendar.current.dateComponents([.hour, .minute], from: newValue)
            reminderHour = components.hour ?? reminderHour
            reminderMinute = components.minute ?? reminderMinute
            
            if remindersEnabled {
                Task {
                    await scheduleReminder()
                }
            }
        }
        .onChange(of: scenePhase) { _, phase in
            guard phase == .active else { return }
            Task {
                await refreshStatuses()
            }
        }
    }
    
    private var notificationStatusDescription: String {
        switch notificationStatus {
        case .notDetermined:
            return "Belum diminta"
        case .denied:
            return "Ditolak"
        case .authorized:
            return "Diizinkan"
        case .provisional:
            return "Sementara"
        case .ephemeral:
            return "Sementara"
        @unknown default:
            return "Tidak diketahui"
        }
    }
    
    private func syncReminderDateFromStorage() {
        reminderTime = Calendar.current.date(
            from: DateComponents(hour: reminderHour, minute: reminderMinute)
        ) ?? Self.defaultReminderDate
    }

    private func prepareExport() {
        do {
            exportDocument = try ReflectionExporter.makeDocument(reflections: reflections)
            dataStatusMessage = nil
            isExporting = true
        } catch {
            dataStatusMessage = "Arsip refleksi belum dapat dibuat. Coba lagi."
        }
    }

    private func handleExportResult(_ result: Result<URL, Error>) {
        switch result {
        case .success:
            dataStatusMessage = "Arsip refleksi berhasil diekspor."
        case .failure(let error):
            if (error as? CocoaError)?.code != .userCancelled {
                dataStatusMessage = "Arsip refleksi belum dapat disimpan. Coba lagi."
            }
        }
        exportDocument = nil
    }

    private func deleteAllData() {
        do {
            for reflection in reflections {
                modelContext.delete(reflection)
            }
            try modelContext.save()

            ReminderScheduler.cancelDailyReminder()
            remindersEnabled = false
            hasPromptedForReminder = false
            statusMessage = nil
            dataStatusMessage = "Semua refleksi telah dihapus dan pengingat harian dimatikan."
        } catch {
            modelContext.rollback()
            dataStatusMessage = "Data belum dapat dihapus. Periksa koneksi iCloud dan coba lagi."
        }
    }
    
    private func refreshStatuses() async {
        notificationStatus = await ReminderScheduler.authorizationStatus()
        iCloudStatus = await cloudAccountStatusDescription()
    }
    
    private func handleReminderToggle(_ isEnabled: Bool) async {
        statusMessage = nil
        
        if isEnabled {
            await enableReminder()
        } else {
            ReminderScheduler.cancelDailyReminder()
            statusMessage = "Pengingat harian dimatikan."
        }
        
        await refreshStatuses()
    }
    
    private func enableReminder() async {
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
                statusMessage = "Izin notifikasi belum diberikan."
                return
            }
            
            await scheduleReminder()
        } catch {
            remindersEnabled = false
            statusMessage = "Tidak dapat mengaktifkan pengingat saat ini."
        }
    }
    
    private func scheduleReminder() async {
        do {
            try await ReminderScheduler.scheduleDailyReminder(
                hour: reminderHour,
                minute: reminderMinute
            )
            statusMessage = "Pengingat harian sudah dijadwalkan."
        } catch {
            remindersEnabled = false
            statusMessage = "Pengingat gagal dijadwalkan."
        }
    }
    
    private func cloudAccountStatusDescription() async -> String {
        do {
            let status = try await CKContainer(identifier: "iCloud.com.joshuamanik.anakdomba").accountStatus()
            
            switch status {
            case .available:
                return "Aktif"
            case .noAccount:
                return "Belum masuk iCloud"
            case .restricted:
                return "Dibatasi"
            case .couldNotDetermine:
                return "Tidak dapat dipastikan"
            case .temporarilyUnavailable:
                return "Sementara tidak tersedia"
            @unknown default:
                return "Tidak diketahui"
            }
        } catch {
            return "Tidak dapat dipastikan"
        }
    }
}

private struct SettingsStatusRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
            Spacer()
            Text(value)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.trailing)
        }
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}
