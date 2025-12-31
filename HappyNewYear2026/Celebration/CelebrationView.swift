//
//  CelebrationView.swift
//  HappyNewYear2026
//
//  Created by Koussaïla Ben Mamar on 29/12/2025.
//

import SwiftUI
import Observation

struct CelebrationView: View {
    let viewModel = CelebrationViewModel()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            if viewModel.checkImage() {
                Image(viewModel.image)
                    .resizable()
                    .ignoresSafeArea(.all)
                    .transition(.opacity)
                    .opacity(viewModel.showImage ? 1 : 0)
                    .zIndex(1)
            }
            
            GeometryReader { geometry in
                VStack(alignment: .leading) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "arrow.left")
                            .foregroundStyle(.image(Image("GoldFoil")))
                            .font(.system(size: 40, weight: .semibold))
                            .glowBorder(color: .black, lineWidth: 3)
                            .padding(10)
                    }
                    .glassEffect(.clear.interactive())
                }
                .position(x: geometry.safeAreaInsets.leading + 50, y: geometry.safeAreaInsets.top - 15)
                .zIndex(2)
                
                if viewModel.showMainText {
                    VStack(spacing: 10) {
                        Text("happyNewYear")
                            .font(.scalableSystem(size: Constants.HappyNewYearAnimation.happyNewYearFontSize, weight: .semibold, textStyle: .title1))
                            .foregroundStyle(.image(Image("GoldFoil")))
                            .glowBorder(color: .black, lineWidth: 2)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 20)
                            
                        Text("2026")
                            .font(.scalableSystem(size: Constants.HappyNewYearAnimation.yearFontSize, weight: .semibold, textStyle: .title1))
                            .foregroundStyle(.image(Image("GoldFoil")))
                            .glowBorder(color: .black, lineWidth: 2)
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel(String(localized: "happyNewYear") + " 2026")
                    .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                }
                
                if viewModel.showSecondText {
                    VStack {
                        Text(NSLocalizedString(viewModel.newYearMessage, comment: ""))
                            .font(.scalableSystem(size: Constants.HappyNewYearAnimation.messageFontSize, weight: .semibold, textStyle: .title3))
                            .foregroundStyle(.image(Image("GoldFoil")))
                            .glowBorder(color: .black, lineWidth: 2)
                            .transition(.opacity)
                            .opacity(viewModel.showSecondText ? 1 : 0)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 20)
                    }
                    .accessibilityLabel(NSLocalizedString(viewModel.newYearMessage, comment: ""))
                    .position(x: geometry.size.width / 2, y: geometry.size.height - Constants.HappyNewYearAnimation.messageYposition)
                }
            }.zIndex(2)
        }
        .task {
            await viewModel.initData()
            
            withAnimation(Animation.easeInOut(duration: 2)) {
                viewModel.triggerAction(action: .showImage)
            }
            
            Task {
                try await Task.sleep(nanoseconds: 1 * 1_000_000_000)
                
                withAnimation(Animation.easeInOut(duration: 2)) {
                    viewModel.triggerAction(action: .showMainText)
                }
            }
            
            Task {
                try await Task.sleep(nanoseconds: 2 * 1_000_000_000)
                
                withAnimation(Animation.easeInOut(duration: 2)) {
                    viewModel.triggerAction(action: .showSecondText)
                }
            }
        }
        .onReceive(viewModel.timer) { _ in
            viewModel.seconds += 1
            if viewModel.seconds % 8 == 0 {
                switchImageAnimation()
            }
        }.background(.black)
    }
    
    private func switchImageAnimation() {
        // 1) Effet de fondu de 1 seconde
        withAnimation(Animation.easeInOut(duration: 1)) {
            viewModel.update(action: .transition)
        }
        
        // 2) Apparition de l'image suivante 2 secondes après
        Task {
            try await Task.sleep(nanoseconds: 1 * 1_000_000_000)
            
            withAnimation(Animation.easeInOut(duration: 2)) {
                viewModel.update(action: .showImage)
            }
        }
        
        // 3) Apparition du message secondaire 2 secondes après
        Task {
            try await Task.sleep(nanoseconds: 2 * 1_000_000_000)
            
            withAnimation(Animation.easeInOut(duration: 2)) {
                viewModel.update(action: .showSecondText)
            }
        }
    }
}

#Preview("Celebration (English)") {
    CelebrationView()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "kab-DZ"))
}

#Preview("Celebration (Français)") {
    CelebrationView()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "kab-DZ"))
}

#Preview("Celebration (Kabyle)") {
    CelebrationView()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "kab-DZ"))
}
