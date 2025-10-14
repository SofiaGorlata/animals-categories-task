//
//  AnimalsService.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 12.10.2025.
//

import Foundation
import Dependencies

struct Constants {
    struct UrlString {
        static func animals() -> String {
            return "https://raw.githubusercontent.com/Promova/promova-test-task-iOS/main/animals.json"
        }
    }
}

enum NetworkError: Error {
    case badUrl
    case decodingError
    case noData
    
    var description: String {
        switch self {
        case .badUrl:
            return "Something went wrong"
        case .decodingError:
            return "Something went wrong during updating"
        case .noData:
            return "No data"
        }
    }
}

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

extension DependencyValues {
    var animalService: AnimalsServiceProtocol {
        get { self[AnimalsServiceKey.self] }
        set { self[AnimalsServiceKey.self] = newValue }
    }
    
    private enum AnimalsServiceKey: DependencyKey {
        static let liveValue: AnimalsServiceProtocol = AnimalsService()
    }
}
