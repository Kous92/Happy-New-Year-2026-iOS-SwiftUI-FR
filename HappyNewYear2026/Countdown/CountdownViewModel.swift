//
//  CountdownViewModel.swift
//  HappyNewYear2026
//
//  Created by Koussaïla Ben Mamar on 29/12/2025.
//

import Foundation
import Observation
import Combine

@Observable final class CountdownViewModel {
    var countdownSeconds = 10
    var countdownEnabled = false
    var showSecondScreen = false
    var hideButton = false
    var timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    func setCountdown() {
        countdownSeconds = 10
        hideButton.toggle()
        showSecondScreen = false
    }
    
    // Cela permet de mettre à jour le compte à rebours toutes les secondes
    func updateCountdown() async {
        if self.countdownSeconds > 0 && countdownEnabled {
            self.countdownSeconds -= 1
            
            // Temps écoulé, on transite à l'écran suivant
            if self.countdownSeconds == 0 {
                showSecondScreen.toggle()
            }
        } else {
            // On arrête le compte à rebours
            timer.upstream.connect().cancel()
            self.hideButton = false
            self.countdownEnabled = false
        }
    }
    
    // Cela permet de mettre à jour le compte à rebours toutes les secondes
    func updateCountdownAsync() async {
        if self.countdownSeconds > 0 && countdownEnabled {
            self.countdownSeconds -= 1
            
            // Temps écoulé, on transite à l'écran suivant
            if self.countdownSeconds == 0 {
                showSecondScreen.toggle()
            }
        } else {
            // On arrête le compte à rebours
            timer.upstream.connect().cancel()
            self.hideButton = false
            self.countdownEnabled = false
        }
    }
    
    @concurrent func fetchData() async {
        let service = JSONFileReader()
        
        do {
            let data = try await service.loadData()
            print(data)
        } catch APIError.errorMessage(let message) {
            print(message)
        } catch {
            print(error.localizedDescription)
        }
    }
}
