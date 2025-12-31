//
//  APIError.swift
//  HappyNewYear2026
//
//  Created by Koussaïla Ben Mamar on 29/12/2025.
//

enum APIError: Error, Sendable {
    case errorMessage(String)
        
    var errorMessageString: String {
        switch self {
        case .errorMessage(let message):
            return message
        }
    }
}
