//
//  TodosViewModel.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//


final class TodosViewModel {
    
    var todos: [Todo] = []
    var reloadTable: (() -> Void)?
    
    func fetchTodos() {
        Task {
            do {
                todos = try await NetworkManager.shared.fetchTodos()
                reloadTable?()
            } catch {
                print("Todos error:", error)
            }
        }
    }
}
