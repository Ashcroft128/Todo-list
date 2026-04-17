//
//  Model.swift
//  Todo list
//
//  Created by user on 04.04.2026.
//

import Foundation
import SwiftData


@Model
class Task: Identifiable, Equatable {
    var id: UUID = UUID()
    var title: String
    var isDone: Bool
    init(title: String, isDone: Bool = false) {
        self.title = title
        self.isDone = isDone
    }
}
