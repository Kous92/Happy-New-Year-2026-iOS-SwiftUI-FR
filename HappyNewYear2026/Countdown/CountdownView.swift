//
//  CountdownView.swift
//  HappyNewYear2026
//
//  Created by Koussaïla Ben Mamar on 29/12/2025.
//

import SwiftUI
import Combine

struct CountdownView: View {
    @Bindable var viewModel = CountdownViewModel()
    
    var body: some View {
        ZStack {
            Image(.happyNewYearGold)
                .resizable()
                .ignoresSafeArea(.all)
                .zIndex(0)
            
            GeometryReader { geometry in
                VStack {
                    Text("\(viewModel.countdownSeconds)")
                        .font(.system(size: Constants.Countdown.countdownFontSize))
                        .fontWeight(.medium)
                        .foregroundStyle(.image(Image("GoldFoil")))
                        .glowBorder(color: .black, lineWidth: 2)
                        .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                        .hide(isHidden: !viewModel.countdownEnabled)
                        .onReceive(viewModel.timer) { _ in
                            Task {
                                await viewModel.updateCountdown()
                            }
                            
                        }
                        .fullScreenCover(isPresented: $viewModel.showSecondScreen) {
                            withAnimation {
                                CelebrationView()
                            }
                        }.zIndex(2)
                        .accessibilityLabel("\(viewModel.countdownSeconds)")
                    
                    Button {
                        viewModel.setCountdown()
                        
                        withAnimation {
                            viewModel.countdownEnabled.toggle()
                        }
                        
                        viewModel.timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
                    } label: {
                        GoldenButton()
                    }
                    .hide(isHidden: viewModel.hideButton)
                    .frame(alignment: .bottom)
                    .padding(.bottom, Constants.Countdown.goldenButtonBottomMargin)
                }
            }
            .zIndex(1)
        }
        .background(.black)
        .task {
            await viewModel.fetchData()
        }
    }
}

#Preview("Countdown (English)") {
    CountdownView()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "en"))
}

#Preview("Countdown (Français)") {
    CountdownView()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "fr"))
}

#Preview("Countdown (Kabyle)") {
    CountdownView()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "kab-DZ"))
}
