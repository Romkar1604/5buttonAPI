//
//  UsersViewModel.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//


final class UsersViewModel {
    
    var users: [User] = []
    var reloadTable: (() -> Void)?
    
    func fetchUsers() {
        Task {
            do {
                users = try await NetworkManager.shared.fetchUsers()
                reloadTable?()
            } catch {
                print("Users error:", error)
            }
        }
    }
}
