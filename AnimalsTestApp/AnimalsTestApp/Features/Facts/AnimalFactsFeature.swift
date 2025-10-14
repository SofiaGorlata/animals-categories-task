//
//  AnimalFactsFeature.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 14.10.2025.
//

import Foundation
import ComposableArchitecture

@Reducer
struct AnimalFactsFeature {
    @ObservableState
    struct State: Equatable, Identifiable {
        var id: UUID { animal.id }
        var animal: Animal
        var currentIndex: Int = 0
        
        var facts: [AnimalFact]  {
            guard let facts = animal.content else { return [] }
            return facts
        }
    }
    
    enum Action: BindableAction, Equatable {
        case onAppear
        case nextFact
        case previousFact
        
        case binding(BindingAction<State>)
    }
    
    var body: some ReducerOf<Self> {
        BindingReducer()
        Reduce { state, action in
            switch action {
            case .onAppear:
                return .none
            case .nextFact:
                if let animalContentList = state.animal.content, state.currentIndex < animalContentList.count - 1 {
                    state.currentIndex += 1
                }
                return .none
            case .previousFact:
                if state.currentIndex > 0 {
                    state.currentIndex -= 1
                }
                return .none
            case .binding(_):
                return .none
            }
        }
    }
}
