//
//  AnimalsFeature.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 12.10.2025.
//

import Foundation
import ComposableArchitecture
import SwiftUI

@Reducer
struct AnimalsFeature {
    
    @ObservableState
    struct State: Equatable {
        var animals: [Animal] = []
        var isLoading = false
        var error: NetworkError?
        var path = StackState<AnimalFactsFeature.State>()
    }
    
    enum Action: Equatable {
        case onAppear
        case loaded(Result<[Animal], NetworkError>)
        case animalTapped(Animal)
        case path(StackAction<AnimalFactsFeature.State, AnimalFactsFeature.Action>)
    }
    
    @Dependency(\.animalService) var animalService
    
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .onAppear:
                guard state.animals.isEmpty else { return .none }
                state.isLoading = true
                state.error = nil
                return .run { send in
                    do {
                        let animals = try await animalService.fetchAnimals().sorted(by: { $0.order < $1.order})
                        await send(.loaded(.success(animals)))
                    } catch let networkError as NetworkError {
                        await send(.loaded(.failure(networkError)))
                    } catch {
                        await send(.loaded(.failure(.noData)))
                    }
                }
                
            case let .loaded(.success(animals)):
                state.isLoading = false
                state.animals = animals
                return .none
                
            case let .loaded(.failure(error)):
                state.isLoading = false
                state.error = error
                return .none
                
            case let .animalTapped(animal):
                state.path.append(AnimalFactsFeature.State(animal: animal))
                return .none
                
            case .path:
                return .none
            }
        }.forEach(\.path, action: \.path) {
            AnimalFactsFeature()
        }
    }
}
//
//
//func reduce(into state: inout State, action: Action) -> Effect<Action> {
//    switch action {
//    case .onAppear:
//        print("here")
//        guard state.animals.isEmpty else { return .none }
//        
//        state.isLoading = true
//        state.error = nil
//        
//        return .run { send in
//            do {
//                let animals = try await animalService.fetchAnimals()
//                await send(.loaded(.success(animals)))
//            } catch {
//                await send(.loaded(.failure(.noData)))
//            }
//        }
//        
//    case let .loaded(.success(animals)):
//        state.isLoading = false
//        state.animals = animals
//        return .none
//        
//    case let .loaded(.failure(error)):
//        state.isLoading = false
//        state.error = "Error occured"
//        return .none
//    case .animalTapped(animal):
//        state.selectedAnimal = AnimalFactsFeature.State(animal: animal)
//        return .none
//    }
//}
//
