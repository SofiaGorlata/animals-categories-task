//
//  AnimalsTestAppApp.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 12.10.2025.
//

import SwiftUI
import ComposableArchitecture

@main
struct AnimalsTestAppApp: App {
    static let store = Store(initialState: AnimalsFeature.State()) {
        AnimalsFeature()
            ._printChanges()
    }
    
    var body: some Scene {
        WindowGroup {
            AnimalsListView(store: AnimalsTestAppApp.store)
        }
    }
}
