//
//  ReminderScheduler.swift
//  AnakDomba
//
//  Created by OpenAI on 18/06/26.
//

import Foundation
import UserNotifications

enum ReminderStorage {
    static let isEnabledKey = "dailyReminderIsEnabled"
    static let hourKey = "dailyReminderHour"
    static let minuteKey = "dailyReminderMinute"
    static let hasPromptedAfterFirstSaveKey = "hasPromptedForReminderAfterFirstSave"
}

enum ReminderScheduler {
    static let dailyReminderIdentifier = "dailyDevotionalReminder"
    
    static func authorizationStatus() async -> UNAuthorizationStatus {
        await UNUserNotificationCenter.current().notificationSettings().authorizationStatus
    }
    
    static func requestAuthorization() async throws -> Bool {
        try await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound])
    }
    
    static func scheduleDailyReminder(hour: Int, minute: Int) async throws {
        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute
        
        let content = UNMutableNotificationContent()
        content.title = "Waktu refleksi singkat"
        content.body = "Ambil beberapa menit untuk hadir di hadapan Tuhan dan menuliskan isi hatimu."
        content.sound = .default
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(
            identifier: dailyReminderIdentifier,
            content: content,
            trigger: trigger
        )
        
        UNUserNotificationCenter.current().removePendingNotificationRequests(
            withIdentifiers: [dailyReminderIdentifier]
        )
        try await UNUserNotificationCenter.current().add(request)
    }
    
    static func cancelDailyReminder() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(
            withIdentifiers: [dailyReminderIdentifier]
        )
    }
}
