//
//  Todo_listApp.swift
//  Todo list
//
//  Created by user on 04.04.2026.
//

import SwiftUI
import SwiftData

@main
struct Todo_listApp: App {
    var body: some Scene {
        WindowGroup {
            FirstView()
        }
        .modelContainer(for:Task.self)
    }
}
