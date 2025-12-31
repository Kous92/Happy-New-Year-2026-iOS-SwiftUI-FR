//
//  JSONFileReader.swift
//  HappyNewYear2026
//
//  Created by Koussaïla Ben Mamar on 29/12/2025.
//


import Foundation

actor JSONFileReader {
    func loadData() throws -> [Celebration] {
        let fileName = "CelebrationData"
        print("Chargement du fichier \(fileName).json")
        
        guard let path = Bundle.main.path(forResource: fileName, ofType: "json") else {
            // print("Le fichier \(fileName) n'existe pas.")
            throw APIError.errorMessage("Le fichier \(fileName) n'existe pas.")
        }
        
        print("Le fichier \(fileName) existe.")
        let fileURL = URL(fileURLWithPath: path)
        
        var output = [Celebration]()
        do {
            let data = try Data(contentsOf: fileURL)
            
            #if DEBUG
            print(data.prettyPrintedJSONString ?? "JSON indisponible")
            #endif
            
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            
            output = try decoder.decode([Celebration].self, from: data)
            print("Succès.")
        }
        catch DecodingError.keyNotFound(let key, let context) {
            throw APIError.errorMessage("Échec du décodage des données chargées en raison d'une clé manquante '\(key.stringValue)' non trouvée – \(context.debugDescription)")
        } catch DecodingError.typeMismatch(_, let context) {
            throw APIError.errorMessage("Échec du décodage des données chargées en raison d'un type incompatible – \(context.debugDescription)")
        } catch DecodingError.valueNotFound(let type, let context) {
            throw APIError.errorMessage("Échec du décodage des données chargées en raison d'une valeur manquante pour le type \(type) – \(context.debugDescription)")
        } catch DecodingError.dataCorrupted(_) {
            throw APIError.errorMessage("Échec du décodage des données chargées en raison d'une source JSON invalide")
        } catch {
            throw APIError.errorMessage("Échec du décodage des données chargées: \(error.localizedDescription)")
        }
        
        return output
    }
}

#if DEBUG
extension Data {
    nonisolated var prettyPrintedJSONString: NSString? {
        guard let jsonObject = try? JSONSerialization.jsonObject(with: self, options: []),
              let data = try? JSONSerialization.data(withJSONObject: jsonObject,
                                                       options: [.prettyPrinted]),
              let prettyJSON = NSString(data: data, encoding: String.Encoding.utf8.rawValue) else {
                  return nil
               }

        return prettyJSON
    }
}
#endif
