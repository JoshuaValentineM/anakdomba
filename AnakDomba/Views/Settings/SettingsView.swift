//
//  SettingsView.swift
//  AnakDomba
//
//  Created by OpenAI on 18/06/26.
//

import CloudKit
import SwiftUI
import UserNotifications

struct SettingsView: View {
    @AppStorage(ReminderStorage.isEnabledKey) private var remindersEnabled = false
    @AppStorage(ReminderStorage.hourKey) private var reminderHour = 8
    @AppStorage(ReminderStorage.minuteKey) private var reminderMinute = 0
    
    @Environment(\.scenePhase) private var scenePhase
    @State private var reminderTime = SettingsView.defaultReminderDate
    @State private var notificationStatus: UNAuthorizationStatus = .notDetermined
    @State private var iCloudStatus = "Memeriksa..."
    @State private var statusMessage: String?
    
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
                Text("Tidak ada berbagi, ekspor, profil publik, akun aplikasi, atau server backend pada v1.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } header: {
                Text("Privasi")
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
