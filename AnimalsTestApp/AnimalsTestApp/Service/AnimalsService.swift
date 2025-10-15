//
//  AnimalsService.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 12.10.2025.
//

import Foundation

protocol AnimalsServiceProtocol {
    func fetchAnimals() async throws -> [Animal]
}

final class AnimalsService: AnimalsServiceProtocol {
    
    func fetchAnimals() async throws -> [Animal] {
        guard let url = URL(string: Constants.UrlString.animals()) else {
            throw NetworkError.badUrl
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        
        do {
            return try JSONDecoder().decode([Animal].self, from: data)
        } catch {
            throw NetworkError.decodingError
        }
    }
}
