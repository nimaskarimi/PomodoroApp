//
//  AppBackground.swift
//
//  Provides a decorative gradient background used across multiple views.
//  Ensures visual consistency throughout the app.
//

import SwiftUI

struct AppBackground: View {
    var body: some View {
        LinearGradient(
            colors: [Color.red.opacity(0.9), Color.orange.opacity(0.8)],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}
