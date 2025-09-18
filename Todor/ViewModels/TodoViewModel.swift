//
//  TodoViewModel.swift
//  Todor
//
//  Created by Rehan on 18/09/25.
//

import Foundation
import SwiftUI

/**
 The ViewModel will:
 - Own the @Published todos array (state).
 - Expose functions for add, delete, toggle.
 - Use ObservableObject so the View updates automatically.
 */
@MainActor
class TodoViewModel: ObservableObject {
    @Published var todos: [TodoItemModel] = []
    @Published var newTask: String = ""
    
    func addTask() {
        guard !newTask.isEmpty else { return }
        let task = TodoItemModel(title: newTask)
        todos.append(task)
        newTask = ""
    }
    
    func deleteTask(_ todo: TodoItemModel) {
        if let index = todos.firstIndex(where: { $0.id == todo.id }) {
            todos.remove(at: index)
        }
    }
    
    func toggleTask(_ todo: TodoItemModel) {
        if let index = todos.firstIndex(where: { $0.id == todo.id }) {
            todos[index].isDone.toggle()
        }
    }
}
