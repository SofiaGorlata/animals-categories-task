//
//  AnimalFactCard.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 14.10.2025.
//

import SwiftUI

struct AnimalFactCard: View {
    let fact: AnimalFact
    let currentIndex: Int
    let totalCount: Int
    let onNext: () -> Void
    let onPrevious: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            VStack(spacing: 16) {
                AsyncImage(url: fact.image) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding()
                .frame(height: 250)
                Text(fact.fact)
                    .font(.title3)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .padding()
                HStack {
                    Button(action: { onPrevious() }) {
                        Image(systemName: "arrow.left.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
                    .disabled(currentIndex == 0)
                    .padding()
                    Spacer()
                    
                    Button(action: { onNext() }) {
                        Image(systemName: "arrow.right.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
                    .disabled(currentIndex == totalCount - 1)
                    .padding()
                }
            }
            .background(Color(.pink))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            
        }
        .padding()
    }
}

#Preview {
    AnimalFactCard(
        fact: AnimalFact.factPlaceholder,
        currentIndex: 0,
        totalCount: 1,
        onNext: {},
        onPrevious: {}
    )
}
