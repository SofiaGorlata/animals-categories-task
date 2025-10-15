//
//  Dependencies.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 15.10.2025.
//

import Foundation
import Dependencies

extension DependencyValues {
    var animalService: AnimalsServiceProtocol {
        get { self[AnimalsServiceKey.self] }
        set { self[AnimalsServiceKey.self] = newValue }
    }
    
    private enum AnimalsServiceKey: DependencyKey {
        static let liveValue: AnimalsServiceProtocol = AnimalsService()
    }
}

