//
//  ImagePlaceholder.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 13.10.2025.
//

import SwiftUI

struct ImagePlaceholder: View {
    var body: some View {
        VStack {
            ProgressView()
                .padding()
                .foregroundStyle(.white)
            Text("Loading...")
                .foregroundStyle(.white)
        }
        .frame(height: 180)
        .frame(width: 180)
    }
}

#Preview {
    ImagePlaceholder()
}
