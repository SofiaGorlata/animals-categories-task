//
//  ComingSoonView.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 14.10.2025.
//

import SwiftUI

struct ComingSoonView: View {
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            Color.black.opacity(0.6)
            Image("coming_soon")
                .resizable()
                .frame(width: 100, height: 100)
        }
        .cornerRadius(16)
        .ignoresSafeArea(edges: .all)
    }
}

#Preview {
    ComingSoonView()
}
