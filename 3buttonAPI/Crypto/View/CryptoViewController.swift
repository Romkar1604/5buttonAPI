//
//  CryptoViewController.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//

import UIKit

final class CryptoViewController: UIViewController {
    
    private let tableView = UITableView()
    private var crypto: Crypto?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Crypto"
        view.backgroundColor = .systemBackground
        
        setupTableView()
        fetchCrypto()
    }
    
    private func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.register(CryptoCell.self, forCellReuseIdentifier: CryptoCell.identifier)
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }
    
    private func fetchCrypto() {
        Task {
            do {
                crypto = try await NetworkManager.shared.fetchCrypto()
                tableView.reloadData()
            } catch {
                print(error)
            }
        }
    }
}

extension CryptoViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView,numberOfRowsInSection section: Int) -> Int {
        crypto == nil ? 0 : 2
    }
    
    func tableView(_ tableView: UITableView,cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: CryptoCell.identifier,for: indexPath) as! CryptoCell
        
        guard let crypto = crypto else { return cell }
        
        if indexPath.row == 0 {
            cell.configure(name: "Bitcoin",price: crypto.bitcoin?.usd ?? 0.0)
        } else {
            cell.configure(name: "Ethereum",price: crypto.ethereum?.usd ?? 0.0)
        }
        
        return cell
    }
}
