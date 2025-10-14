//
//  Animal.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 12.10.2025.
//

import Foundation

struct Animal: Equatable, Identifiable, Codable {
    var id = UUID()
    let title: String
    let description: String
    let image: URL?
    let status: Status
    let order: Int
    let content: [AnimalFact]?
    
    var facts: [AnimalFact] { content ?? [] }
    
    enum Status: String, Codable, Equatable {
        case free
        case paid
    }
    
    enum CodingKeys: String, CodingKey {
        case title, description, image, status, order, content
    }
    
    static let placeholder = Animal(
        id: UUID(),
        title: "Dogs 🐕",
        description: "Different facts about dogs",
        image: URL(string: "https://upload.wikimedia.org/wikipedia/commons/2/2b/WelshCorgi.jpeg"),
        status: .free,
        order: 1,
        content: [
            AnimalFact(
                fact: "France has the 2nd highest dog population.",
                image: URL(string: "https://images.dog.ceo/breeds/spaniel-welsh/n02102177_3729.jpg")
            ),
            AnimalFact.factPlaceholder
        ]
    )
}

struct AnimalFact: Equatable, Codable, Identifiable {
    let id = UUID()
    let fact: String
    let image: URL?
    
    enum CodingKeys: String, CodingKey {
        case fact
        case image
    }
    
    static let factPlaceholder = AnimalFact(
        fact: "Second fact about dogs.",
        image: URL(string: "https://images.dog.ceo/breeds/spaniel-welsh/n02102177_3729.jpg")
    )
}
