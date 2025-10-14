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
                .font(.largeTitle)
            Text("Loading...")
        }
        .padding(.vertical, 50)
        .frame(height: 180)
        .frame(width: 180)
        .background {
            //Color.gray.opacity(0.4)
        }
    }
}

#Preview {
    ImagePlaceholder()
}
