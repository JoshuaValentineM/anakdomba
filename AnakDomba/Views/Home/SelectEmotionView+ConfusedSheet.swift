//
//  SelectEmotionView+ConfusedSheet.swift
//  AnakDomba
//
//  The `Tidak yakin` helper sheet for SelectEmotionView.
//

import SwiftUI

extension SelectEmotionView {
    private var confusedSheetBackground: some View {
        ZStack {
            AppTheme.baseBackground(for: colorScheme)
            Rectangle()
                .fill(.ultraThinMaterial)
            LinearGradient(
                colors: [
                    selectedAccentColor.opacity(AppTheme.screenTintOpacity(for: colorScheme, emphasized: true)),
                    Color.clear
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
        .ignoresSafeArea()
    }
    
    // MARK: - Confused Flow Sheet
    var confusedFlowSheet: some View {
        NavigationStack {
            ZStack {
                if confusedStep == 2 {
                    // Step 3: Confirmation
                    VStack(spacing: 24) {
                        Spacer()
                        
                        Text("🤔")
                            .font(.largeTitle)
                        
                        Text("Dari apa yang telah terjadi ini,\njadi apa yang kamu rasakan?")
                            .font(.title3)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.primary)
                        
                        Spacer()
                        
                        Button(action: {
                            showingConfusedSheet = false
                            confusedStep = 0
                            confusedInput = ""
                            beforeYouBeginText = nil
                        }) {
                                Text("Kembali ke pilihan")
                                    .font(.headline)
                                    .foregroundColor(AppTheme.inverseText(for: colorScheme))
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(AppTheme.primaryButtonTint(for: nil, scheme: colorScheme))
                                    .cornerRadius(12)
                            }
                        .padding(.horizontal, 24)
                        .padding(.bottom, 40)
                    }
                    .background(confusedSheetBackground)
                } else if confusedStep == 1 {
                    // Step 2: Suggestions (directly go to reflection or back to grid)
                    VStack(spacing: 24) {
                        if suggestedEmotions.isEmpty {
                            Spacer()
                            
                            VStack(spacing: 14) {
                                Image(systemName: "sparkles.rectangle.stack")
                                    .font(.title)
                                    .foregroundStyle(colorScheme == .dark ? Color.white.opacity(0.9) : .primary)
                                
                                Text("Belum ada perasaan yang cukup cocok dari ceritamu.")
                                    .font(.headline)
                                    .foregroundStyle(.primary)
                                    .multilineTextAlignment(.center)
                                
                                Text("Coba pilih secara manual supaya kamu tetap bisa mulai refleksi.")
                                    .font(.body)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center)
                            }
                            .padding(.horizontal, 24)
                            
                            Button(action: {
                                showingConfusedSheet = false
                                confusedStep = 0
                                confusedInput = ""
                                beforeYouBeginText = nil
                            }) {
                                Text("Kembali pilih perasaan")
                                    .font(.headline)
                                    .foregroundColor(AppTheme.inverseText(for: colorScheme))
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(AppTheme.primaryButtonTint(for: nil, scheme: colorScheme))
                                    .cornerRadius(12)
                            }
                            .padding(.horizontal, 24)
                        } else {
                            Text("Berdasarkan tulisanmu,\nmungkin kamu merasa:")
                                .font(.title3)
                                .multilineTextAlignment(.center)
                                .foregroundColor(.primary)
                                .padding(.top, 40)
                            
                            if suggestedEmotions.count == 1 {
                                HStack {
                                    Spacer()
                                    suggestionChipLarge(suggestedEmotions[0])
                                        .frame(maxWidth: 140)
                                    Spacer()
                                }
                                .padding(.horizontal, 24)
                            } else if suggestedEmotions.count == 2 {
                                HStack(spacing: 16) {
                                    ForEach(suggestedEmotions) { emotion in
                                        suggestionChipLarge(emotion)
                                            .frame(maxWidth: 140)
                                    }
                                }
                                .frame(maxWidth: .infinity, alignment: .center)
                                .padding(.horizontal, 24)
                            } else {
                                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                                    ForEach(suggestedEmotions) { emotion in
                                        suggestionChipLarge(emotion)
                                    }
                                }
                                .padding(.horizontal, 24)
                            }
                            
                            Text("Atau")
                                .font(.body)
                                .foregroundStyle(.secondary)
                            
                            Button(action: {
                                beforeYouBeginText = confusedInput
                                showingConfusedSheet = false
                                confusedStep = 0
                                confusedInput = ""
                            }) {
                                Text("Kembali ke pilih perasaan")
                                    .font(.body)
                                    .foregroundColor(AppTheme.primaryButtonTint(for: nil, scheme: colorScheme))
                            }
                        }
                        
                        Spacer()
                    }
                    .background(confusedSheetBackground)
                } else {
                    // Step 1: Input
                    VStack(spacing: 24) {
                        Text("Apa yang sedang terjadi?")
                            .font(.title2)
                            .bold()
                            .foregroundColor(.primary)
                            .padding(.top, 40)
                        
                        Text("Tuliskan apa yang ada di pikiran dan hatimu")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        TextEditor(text: $confusedInput)
                            .scrollContentBackground(.hidden)
                            .background(AppTheme.cardElevatedBackground(for: colorScheme))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(AppTheme.cardStroke(for: colorScheme), lineWidth: 1)
                            )
                            .padding(.horizontal, 16)
                            .frame(maxHeight: 300)
                        
                        Spacer()
                        
                        Button(action: {
                            if !confusedInput.isEmpty {
                                beforeYouBeginText = confusedInput
                                suggestedEmotions = getSuggestedEmotions(from: confusedInput)
                                confusedStep = 1
                            }
                        }) {
                            Text("Lanjutkan")
                                .font(.headline)
                                .foregroundColor(confusedInput.isEmpty ? .secondary : AppTheme.inverseText(for: colorScheme))
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(confusedInput.isEmpty ? AppTheme.tertiaryBackground(for: colorScheme) : AppTheme.primaryButtonTint(for: nil, scheme: colorScheme))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(AppTheme.cardStroke(for: colorScheme), lineWidth: confusedInput.isEmpty ? 1 : 0)
                                )
                                .cornerRadius(12)
                        }
                        .disabled(confusedInput.isEmpty)
                        .padding(.horizontal, 24)
                        .padding(.bottom, 40)
                    }
                    .background(confusedSheetBackground)
                }
            }
        }
        .presentationDetents([.large])
        .presentationDragIndicator(.visible)
    }
    
    // MARK: - Suggestion Chip - Large and Prominent
    func suggestionChipLarge(_ emotion: Emotion) -> some View {
        Button {
            selectSuggestedEmotion(emotion)
        } label: {
            VStack(spacing: 8) {
                Text(emotion.emoji)
                    .font(.title)

                Text(emotion.label)
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.inverseText(for: colorScheme))
            }
            .frame(maxWidth: .infinity)
            .frame(height: 100)
            .background {
                RoundedRectangle(cornerRadius: 16)
                    .fill(AppTheme.suggestionFill(accentColor: emotion.color, scheme: colorScheme))
            }
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .stroke(AppTheme.suggestionStroke(accentColor: emotion.color, scheme: colorScheme), lineWidth: 2)
            }
        }
        .buttonStyle(.plain)
    }
}
