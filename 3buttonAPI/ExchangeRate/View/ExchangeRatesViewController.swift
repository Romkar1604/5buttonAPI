//
//  ExchangeRatesViewController.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//

import UIKit

final class ExchangeRatesViewController: UIViewController {
    
    private let tableView = UITableView()
    private var exchange: ExchangeRate?
    private var rateKeys: [String] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Exchange Rates"
        view.backgroundColor = .systemBackground
        
        setupTableView()
        fetchRates()
    }
    
    private func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.register(RateCell.self,forCellReuseIdentifier: RateCell.identifier)
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }
    
    private func fetchRates() {
        Task {
            do {
                exchange = try await NetworkManager.shared.fetchExchangeRates()
                rateKeys = exchange?.rates?.keys.sorted() ?? []
                tableView.reloadData()
            } catch {
                print(error)
            }
        }
    }
}

extension ExchangeRatesViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView,numberOfRowsInSection section: Int) -> Int {
        rateKeys.count
    }
    
    func tableView(_ tableView: UITableView,cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: RateCell.identifier,for: indexPath) as! RateCell
        
        let key = rateKeys[indexPath.row]
        let value = exchange?.rates?[key] ?? 0.0
        cell.configure(currency: key, value: value)
        
        return cell
    }
}
