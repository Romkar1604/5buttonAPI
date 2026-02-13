//
//  TodosViewController.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//

import UIKit

final class TodosViewController: UIViewController {
    
    private let tableView = UITableView()
    private var todos: [Todo] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Todos"
        view.backgroundColor = .systemBackground
        
        setupTableView()
        fetchTodos()
    }
    
    private func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.register(TodoCell.self,forCellReuseIdentifier: TodoCell.identifier)
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }
    
    private func fetchTodos() {
        Task {
            do {
                todos = try await NetworkManager.shared.fetchTodos()
                tableView.reloadData()
            } catch {
                print(error)
            }
        }
    }
}

extension TodosViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView,numberOfRowsInSection section: Int) -> Int {
        todos.count
    }
    
    func tableView(_ tableView: UITableView,cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: TodoCell.identifier,for: indexPath) as! TodoCell
        
        cell.configure(with: todos[indexPath.row])
        return cell
    }
}
