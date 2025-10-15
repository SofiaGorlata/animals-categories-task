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
                ProgressView("Loading...")
                    .task { await store.send(.onAppear).finish() }
            } else {
                TabView(selection: $store.currentIndex) {
                    ForEach(Array(store.facts.enumerated()), id: \.offset) { index, fact in
                        AnimalFactCard(
                            fact: fact,
                            currentIndex: store.currentIndex,
                            totalCount: store.facts.count,
                            onNext: { store.send(.nextFact) },
                            onPrevious: { store.send(.previousFact) }
                        )
                        .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.easeInOut, value: store.currentIndex)
            }
        }
        .navigationTitle(store.animal.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.light, for: .navigationBar)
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
