//
//  PostsViewModel.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//


final class PostsViewModel {
    
    var posts: [Post] = []
    var reloadTable: (() -> Void)?
    
    func fetchPosts() {
        Task {
            do {
                posts = try await NetworkManager.shared.fetchPosts()
                reloadTable?()
            } catch {
                print("Posts error:", error)
            }
        }
    }
}
