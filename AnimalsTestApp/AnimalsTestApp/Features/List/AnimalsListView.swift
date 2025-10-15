//
//  AnimalsListView.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 13.10.2025.
//

import SwiftUI
import ComposableArchitecture

struct AnimalsListView: View {
    @Bindable var store: StoreOf<AnimalsFeature>
    
    var body: some View {
        NavigationStackStore(
            self.store.scope(state: \.path, action: \.path)
        ) {
            VStack {
                if store.isLoading {
                    ProgressView("Loading")
                } else {
                    ScrollView {
                        ForEach(
                            Array(store.animals.enumerated()),
                            id: \.offset
                        ) { index, animal in
                            AnimalTileView(animal: animal)
                                .onTapGesture {
                                    store.send(.animalTapped(animal))
                                }
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                                .listRowInsets(EdgeInsets())
                        }
                    }
                }
            }
            .task {  await store.send(.onAppear).finish() }
        } destination: {
            factsStore in
            AnimalFactsView(store: factsStore)
        }
    }
}

struct EmptyView: View {
    var body: some View {
        Text("No data")
    }
}

#Preview {
    AnimalsListView(
        store: Store(
            initialState: AnimalsFeature.State(isLoading: true),
            reducer: { AnimalsFeature() }
        )
    )
}

