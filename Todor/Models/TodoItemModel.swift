//
//  TodoModel.swift
//  Todor
//
//  Created by Rehan on 17/09/25.
//

import Foundation

struct TodoItemModel: Identifiable, Codable {
    let id: UUID
    var title: String
    var isDone: Bool = false
    
    init(id: UUID = UUID(), title: String, isDone: Bool = false) {
        self.id = id
        self.title = title
        self.isDone = isDone
    }
}
