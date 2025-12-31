//
//  CelebrationViewModel.swift
//  HappyNewYear2026
//
//  Created by Koussaïla Ben Mamar on 29/12/2025.
//

import Foundation
import Observation
import Combine

@Observable final class CelebrationViewModel {
    private var i = 0
    private(set) var image = ""
    private(set) var newYearMessage = ""
    private(set) var showMainText = false
    private(set) var showSecondText = false
    private(set) var showImage = false
    private(set) var timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    var seconds = 0
    
    private var celebrationData = [Celebration]()
    
    // Étant sur le @MainActor, la vue sera initialisée avec les premiers éléments de la liste.
    private func updateData() {
        image = celebrationData[0].imageData
        newYearMessage = celebrationData[0].messageData
    }
    
    @concurrent nonisolated func initData() async {
        let service = JSONFileReader()
        
        do {
            let data = try await service.loadData()
            print(data)
            await MainActor.run { [weak self] in
                // Ce tableau contient des chaînes en tant que clés pour les images et le support multi-langues de l'application
                self?.celebrationData = data
                self?.updateData()
            }
        } catch APIError.errorMessage(let message) {
            print(message)
        } catch {
            print(error.localizedDescription)
        }
    }
    
    func update(action: CelebrationAction) {
        switch action {
        case .transition:
            showImage.toggle()
            showSecondText.toggle()
        case .showImage:
            i += 1
            image = celebrationData[i].imageData
            showImage.toggle()
            newYearMessage = ""
        case .showSecondText:
            showSecondText.toggle()
            newYearMessage = celebrationData[i].messageData
            
            guard i < celebrationData.count - 1 else {
                timer.upstream.connect().cancel()
                return
            }
        default:
            break
        }
    }
    
    func triggerAction(action: CelebrationAction) {
        switch action {
        case .showMainText:
            showMainText.toggle()
        case .showImage:
            showImage.toggle()
        case .showSecondText:
            showSecondText.toggle()
        default:
            break
        }
    }
    
    func checkImage() -> Bool {
        showImage && !image.isEmpty
    }
}
