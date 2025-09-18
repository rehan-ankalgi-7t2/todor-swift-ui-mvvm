//
//  ContentView.swift
//  Todor
//
//  Created by Rehan on 17/09/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = TodoViewModel()
    @FocusState private var isFocused: Bool
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Text("Your Todo")
                    .font(.largeTitle)
                    .padding()
                
                // Input + Add button
                HStack {
                    TextField("Enter task", text: $viewModel.newTask)
                        .padding(.vertical, 8)
                        .focused($isFocused)
                        .overlay(
                            Rectangle()
                                .frame(height: 2)
                                .foregroundColor(isFocused ? .black : .gray),
                            alignment: .bottom
                        )
                        .animation(.easeInOut, value: isFocused)
                    
                    Button(action: viewModel.addTask) {
                        Image(systemName: "plus")
                            .font(.title2)
                            .foregroundColor(.white)
                            .padding(2)
                            .frame(width: 32, height: 32)
                    }
                    .background(.gray)
                    .cornerRadius(8)
                    .disabled(viewModel.newTask.isEmpty)
                }
                .padding()
                
                // Task list
                List {
                    ForEach(viewModel.todos) { todo in
                        HStack {
                            Button {
                                viewModel.toggleTask(todo)
                            } label: {
                                Image(systemName: todo.isDone ? "checkmark.square.fill" : "square")
                                    .foregroundColor(todo.isDone ? .black : .gray)
                            }
                            
                            Text(todo.title)
                                .strikethrough(todo.isDone)
                                .foregroundColor(todo.isDone ? .gray : .primary)
                            
                            Spacer()
                            
                            Button {
                                viewModel.deleteTask(todo)
                            } label: {
                                Image(systemName: "xmark")
                                    .foregroundColor(.black)
                            }
                            .buttonStyle(.plain)
                        }
                        .contentShape(Rectangle())
                        .listRowSeparator(.visible)
                        .listRowBackground(Color.clear)
                    }
                }
                .scrollContentBackground(.hidden)
                .background(Color.white)
                
                Text("Your Remaining Todos: \(viewModel.todos.isEmpty ? "0" : String(viewModel.todos.filter{ !$0.isDone }.count))")
                    .padding()
                    .italic()
                    .fontWeight(.semibold)
                    
            }
        }
        .navigationTitle("Your Todo")
    }
}


#Preview {
    ContentView()
}
