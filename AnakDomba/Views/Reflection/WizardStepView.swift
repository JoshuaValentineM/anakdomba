//
//  WizardStepView.swift
//  AnakDomba
//
//  Guided journaling step and its text editor.
//

import SwiftUI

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
