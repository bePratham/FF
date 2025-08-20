//
//  FaceFactsApp.swift
//  FaceFacts
//
//  Created by Pratham Singh on 19/08/25.
//

import SwiftUI
import SwiftData

@main
struct FaceFactsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Person.self)
    }
}
