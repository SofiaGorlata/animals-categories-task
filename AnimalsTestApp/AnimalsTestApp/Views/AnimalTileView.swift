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
                VStack (alignment: .leading){
                    Text(animal.title)
                        .foregroundStyle(.white)
                        .bold()
                    Text(animal.description)
                        .foregroundStyle(.white)
                }
                .padding(.vertical, 5)
                .padding(.leading, 10)
                Spacer()
                AsyncImage(url: animal.image) { response in
                    switch response {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(height: 180)
                            .clipped()
                    default:
                        ImagePlaceholder()
                    }
                }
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

    }
}

#Preview {
    AnimalTileView(animal: Animal.placeholder)
}
