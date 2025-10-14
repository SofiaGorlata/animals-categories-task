//
//  AnimalFactsView.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 14.10.2025.
//

import SwiftUI
import ComposableArchitecture

struct AnimalFactsView: View {
    @Bindable var store: StoreOf<AnimalFactsFeature>
    
    var body: some View {
        VStack {
            if store.facts.isEmpty {
                ProgressView("Loading")
                    .task { await store.send(.onAppear).finish() }
            } else {
                TabView(selection: $store.currentIndex) {
                    ForEach(Array(store.facts.enumerated()), id: \.offset) { index, fact in
                        VStack(spacing: 16) {
                            AsyncImage(url: fact.image) { image in
                                image
                                    .resizable()
                                    .scaledToFit()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(height: 250)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            
                            Text(fact.fact)
                                .font(.title3)
                                .multilineTextAlignment(.center)
                                .padding()
                            Spacer()
                            HStack {
                                Button("Previous") { store.send(.previousFact) }
                                    .disabled(store.currentIndex == 0)
                                
                                Spacer()
                                
                                Button("Next") { store.send(.nextFact) }
                                    .disabled(store.currentIndex == store.facts.count - 1)
                            }
                            .padding(.horizontal)
                        }
                        .tag(index)
                        .padding()
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.easeInOut, value: store.currentIndex)
            }
        }
        //            .navigationTitle(store.animal.name)
        //            .navigationBarTitleDisplayMode(.inline)
    }
}


#Preview {
    AnimalFactsView(
        store: Store(
            initialState: AnimalFactsFeature.State(animal: Animal.placeholder),
            reducer: { AnimalFactsFeature() }
        )
    )
}
