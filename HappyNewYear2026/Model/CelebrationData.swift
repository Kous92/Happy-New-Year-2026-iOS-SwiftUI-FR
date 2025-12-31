//
//  CelebrationData.swift
//  HappyNewYear2026
//
//  Created by Koussaïla Ben Mamar on 29/12/2025.
//


import Foundation

struct CelebrationData: Sendable, Decodable {
    let celebrations: [Celebration]
}

struct Celebration: Sendable, Decodable, Identifiable {
    let id = UUID()
    let imageData: String
    let messageData: String
    
    // Requis pour faire la distinction si la structure est décodable et identifiable
    private enum CodingKeys: String, CodingKey {
        case imageData
        case messageData
    }
}