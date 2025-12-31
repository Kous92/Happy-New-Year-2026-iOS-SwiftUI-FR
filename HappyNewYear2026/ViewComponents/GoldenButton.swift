//
//  GoldenButton.swift
//  HappyNewYear2026
//
//  Created by Koussaïla Ben Mamar on 29/12/2025.
//

import SwiftUI

struct GoldenButton: View {
    var body: some View {
        Text("countdown")
            .fontWeight(.medium)
            .frame(width: getWindowSize() * 0.6, height: Constants.Countdown.goldenButtonHeight, alignment: .center)
            .font(.system(size: Constants.Countdown.goldenButtonFontSize))
            .foregroundColor(.black)
            .background(Image("GoldFoil"))
            .cornerRadius(50)
            .overlay(
                RoundedRectangle(cornerRadius: 50)
                    .stroke(.black, lineWidth: 1)
            )
            .accessibilityLabel(String(localized: "countdown"))
    }
}

func getWindowSize() -> CGFloat {
    if let windowSize = UIApplication.shared.connectedScenes.first as? UIWindowScene {
        return windowSize.screen.bounds.width
    }
    
    return 0
}


#Preview("GoldenButton") {
    GoldenButton()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "en"))
}

#Preview("GoldenButton") {
    GoldenButton()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "fr"))
}

#Preview("GoldenButton") {
    GoldenButton()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "kab-DZ"))
}
