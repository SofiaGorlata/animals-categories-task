//
//  AnimalTileView.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 13.10.2025.
//

import SwiftUI

struct AnimalTileView: View {
    let animal: Animal
    
    var body: some View {
        ZStack {
            HStack {
                VStack (alignment: .leading) {
                    Text(animal.title)
                        .foregroundStyle(.white)
                        .bold()
                    Text(animal.description)
                        .foregroundStyle(.white)
                    Spacer()
                    if (animal.status == .paid) {
                        HStack {
                            Image(systemName: "lock")
                                .foregroundColor(.white)
                            Text("Premium")
                                .foregroundStyle(.white)
                                .bold()
                        }
                    }
                }
                .padding()
                Spacer()
                ZStack {
                    AsyncImage(url: animal.image) { response in
                        switch response {
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 180, height: 180)
                                .clipped()
                                .cornerRadius(12)
                        default:
                            ImagePlaceholder()
                        }
                    }
                    if animal.facts.isEmpty {
                        ComingSoonView()
                            .frame(width: 180, height: 180)
                    }
                }
                .padding()
            }
            .frame(maxWidth: .infinity)
            .background {
                Color.pink
            }
        }
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
        .padding(.horizontal)
        .padding(.vertical, 6)
        .frame(maxHeight: 300)
        
    }
}

#Preview {
    AnimalTileView(animal: Animal.placeholder)
}
