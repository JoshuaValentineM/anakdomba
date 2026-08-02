//
//  PersistenceUnavailableView.swift
//  AnakDomba
//

import SwiftUI

struct PersistenceUnavailableView: View {
    let isRetrying: Bool
    let retry: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label("Data belum dapat dibuka", systemImage: "exclamationmark.triangle")
        } description: {
            Text("AnakDomba tidak dapat membuka refleksimu saat ini. Periksa ruang penyimpanan dan koneksi iCloud, lalu coba lagi.")
        } actions: {
            Button("Coba Lagi", systemImage: "arrow.clockwise", action: retry)
                .buttonStyle(.borderedProminent)
                .disabled(isRetrying)
        }
    }
}
