//
//  ContentView.swift
//  AnakDomba
//
//  Created by Joshua Valentine Manik on 10/04/26.
//

import SwiftUI
import SwiftData

enum HomeRoute: Hashable {
    case selectEmotion
    case reflection(Emotion, initialReviewText: String?)
    case settings
}

private struct DailyDevotionalFocus {
    let reference: String
    let prompt: String
}

private let dailyDevotionalFocuses: [DailyDevotionalFocus] = [
    DailyDevotionalFocus(reference: "Mazmur 139:23-24", prompt: "Minta Tuhan menolongmu melihat isi hati dengan jujur dan lembut."),
    DailyDevotionalFocus(reference: "Mazmur 62:8", prompt: "Curahkan isi hatimu kepada Tuhan tanpa perlu merapikannya terlebih dahulu."),
    DailyDevotionalFocus(reference: "Mazmur 42:11", prompt: "Perhatikan bagian hatimu yang gelisah, lalu arahkan lagi kepada pengharapan."),
    DailyDevotionalFocus(reference: "Filipi 4:6-7", prompt: "Ubah satu kekhawatiran menjadi doa yang sederhana dan penuh syukur."),
    DailyDevotionalFocus(reference: "1 Petrus 5:7", prompt: "Sebutkan beban yang ingin kamu serahkan kepada Tuhan hari ini."),
    DailyDevotionalFocus(reference: "Mazmur 94:19", prompt: "Cari satu penghiburan kecil dari Tuhan di tengah pikiran yang ramai."),
    DailyDevotionalFocus(reference: "Mazmur 34:18", prompt: "Datanglah apa adanya, terutama pada bagian hati yang sedang patah."),
    DailyDevotionalFocus(reference: "Ratapan 3:22-23", prompt: "Ingat satu rahmat baru yang Tuhan berikan untuk hari ini.")
]

struct ContentView: View {
    @State private var homePath = NavigationPath()
    
    var body: some View {
        TabView {
            NavigationStack(path: $homePath) {
                HomeView()
                    .navigationDestination(for: HomeRoute.self) { route in
                        switch route {
                        case .selectEmotion:
                            SelectEmotionView { emotion, initialReviewText in
                                homePath.append(HomeRoute.reflection(emotion, initialReviewText: initialReviewText))
                            }
                        case .reflection(let emotion, let initialReviewText):
                            ReflectionView(
                                selectedEmotion: emotion,
                                initialReviewText: initialReviewText,
                                onCloseToHome: {
                                    homePath = NavigationPath()
                                }
                            )
                        case .settings:
                            SettingsView()
                        }
                    }
            }
            .tabItem {
                Label("Beranda", systemImage: "house")
            }

            NavigationStack {
                HistoryView()
            }
                .tabItem {
                    Label("Riwayat", systemImage: "clock")
                }
        }
    }
}

struct HomeView: View {
    @Environment(\.colorScheme) private var colorScheme
    @State private var dailyFocus: DailyDevotionalFocus
    
    init() {
        _dailyFocus = State(
            initialValue: dailyDevotionalFocuses.randomElement()
                ?? DailyDevotionalFocus(reference: "Mazmur 62:8", prompt: "Curahkan isi hatimu kepada Tuhan.")
        )
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
//                Image(colorScheme == .dark ? "Anak_Domba_Horizontal_Logo_White_v2" : "Anak_Domba_Horizontal_Logo_Black")
//                    .resizable()
//                    .scaledToFit()
//                    .frame(maxWidth: 260)
//                    .accessibilityLabel("Anak Domba")
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Datang apa adanya.")
                        .font(.largeTitle)
                        .bold()
                    
                    Text("Pilih perasaanmu, renungkan firman, lalu simpan catatan pribadimu.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
                
                NavigationLink(value: HomeRoute.selectEmotion) {
                    Label("Mulai Refleksi", systemImage: "plus.circle.fill")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(AppTheme.primaryButtonTint(for: nil, scheme: colorScheme))
                        )
                        .foregroundStyle(AppTheme.inverseText(for: colorScheme))
                }
                .buttonStyle(.plain)
                
                VStack(alignment: .leading, spacing: 12) {
                    Label("Sapaan hari ini", systemImage: "book.closed")
                        .font(.headline)
                    
                    Text(dailyFocus.reference)
                        .font(.title3)
                        .bold()
                    
                    Text(dailyFocus.prompt)
                        .font(.body)
                        .fontDesign(.serif)
                        .foregroundStyle(.secondary)
                    
                    Divider()
                    
                    Text("Saat siap, mulai dari emosi yang paling dekat dengan keadaanmu sekarang.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .padding(18)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(AppTheme.cardElevatedBackground(for: colorScheme))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(AppTheme.cardStroke(for: colorScheme), lineWidth: 1)
                )
                .shadow(color: AppTheme.softShadow(for: colorScheme), radius: 10, y: 5)
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(AppTheme.baseBackground(for: colorScheme).ignoresSafeArea())
        .navigationTitle("Beranda")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink(value: HomeRoute.settings) {
                    Label("Pengaturan", systemImage: "gearshape")
                        .labelStyle(.iconOnly)
                }
            }
        }
    }
}

struct PlusButton: View {
    @Environment(\.colorScheme) private var colorScheme
    
    var body: some View {
        ZStack {
            Circle()
                .fill(AppTheme.glassFallbackBackground(for: colorScheme))
                .frame(width: 160, height: 160)
                .adaptiveGlassEffect(in: Circle())
                .overlay(
                    Circle()
                        .stroke(AppTheme.cardStroke(for: colorScheme), lineWidth: 1)
                )
            Image(systemName: "plus")
                .font(.largeTitle)
                .fontWeight(.semibold)
                .accessibilityHidden(true)
        }
    }
}

#Preview {
    ContentView()
}
