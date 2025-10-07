//
//  food_notesApp.swift
//  food-notes
//
//  Created by HEXXT on 3/10/2025.
//

import SwiftUI

@main
struct food_notesApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ContentView().navigationTitle("Notes").navigationBarTitleDisplayMode(.inline)
            }
        }
    }
}
