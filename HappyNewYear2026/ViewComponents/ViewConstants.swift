//
//  ViewConstants.swift
//  HappyNewYear2026
//
//  Created by Koussaïla Ben Mamar on 29/12/2025.
//

import UIKit

// Soit sur iPhone, soit sur iPad
@MainActor fileprivate func isPhone() -> Bool {
    return UIDevice.current.userInterfaceIdiom == .phone
}

struct Constants {
    @MainActor struct Countdown: Sendable {
        static let countdownFontSize: CGFloat = isPhone() ? 165 : 250
        static let goldenButtonHeight: CGFloat = isPhone() ? 50 : 90
        static let goldenButtonFontSize: CGFloat = isPhone() ? 18 : 35
        static let goldenButtonBottomMargin: CGFloat = isPhone() ? 10 : 35
    }
    
    @MainActor struct HappyNewYearAnimation: Sendable {
        static let happyNewYearFontSize: CGFloat = isPhone() ? 50 : 100
        static let yearFontSize: CGFloat = isPhone() ? 90 : 160
        static let messageFontSize: CGFloat = isPhone() ? 30 : 50
        static let messageYposition: CGFloat = isPhone() ? 80 : 120
    }
}
