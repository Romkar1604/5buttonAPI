//
//  HomeVC.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//

import UIKit

final class HomeVC: UIViewController {
    
    private let postsButton = UIButton(type: .system)
    private let ratesButton = UIButton(type: .system)
    private let countriesButton = UIButton(type: .system)
    private let usersButton = UIButton(type: .system)
    private let todosButton = UIButton(type: .system)
    private let cryptoButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "Home"
        
        setupButtons()
        setupConstraints()
    }
    
    private func setupButtons() {
        
        postsButton.setTitle("Posts", for: .normal)
        ratesButton.setTitle("Exchange Rates", for: .normal)
        countriesButton.setTitle("Countries", for: .normal)
        todosButton.setTitle( "Todos", for: .normal)
        usersButton.setTitle( "Users", for: .normal)
        cryptoButton.setTitle("Crypto", for: .normal)
        
        let buttons = [postsButton, ratesButton, countriesButton, todosButton, usersButton, cryptoButton]
        
        buttons.forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.backgroundColor = .systemBlue
            $0.setTitleColor(.white, for: .normal)
            $0.layer.cornerRadius = 8
            $0.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
            view.addSubview($0)
        }
        
        postsButton.addTarget(self, action: #selector(postsTapped), for: .touchUpInside)
        ratesButton.addTarget(self, action: #selector(ratesTapped), for: .touchUpInside)
        countriesButton.addTarget(self, action: #selector(countriesTapped), for: .touchUpInside)
        todosButton.addTarget(self, action: #selector(todosTapped), for: .touchUpInside)
        usersButton.addTarget(self, action: #selector(usersTapped), for: .touchUpInside)
        cryptoButton.addTarget(self, action: #selector(cryptoTapped), for: .touchUpInside)
    }
    
    private func setupConstraints() {
        
        NSLayoutConstraint.activate([
            
            postsButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            postsButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 100),
            postsButton.widthAnchor.constraint(equalToConstant: 220),
            postsButton.heightAnchor.constraint(equalToConstant: 50),
            
            ratesButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            ratesButton.topAnchor.constraint(equalTo: postsButton.bottomAnchor, constant: 30),
            ratesButton.widthAnchor.constraint(equalToConstant: 220),
            ratesButton.heightAnchor.constraint(equalToConstant: 50),
            
            countriesButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            countriesButton.topAnchor.constraint(equalTo: ratesButton.bottomAnchor, constant: 30),
            countriesButton.widthAnchor.constraint(equalToConstant: 220),
            countriesButton.heightAnchor.constraint(equalToConstant: 50),
            
            todosButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            todosButton.topAnchor.constraint(equalTo: countriesButton.bottomAnchor, constant: 30),
            todosButton.widthAnchor.constraint(equalToConstant: 220),
            todosButton.heightAnchor.constraint(equalToConstant: 50),
            
            usersButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            usersButton.topAnchor.constraint(equalTo: todosButton.bottomAnchor, constant: 30),
            usersButton.widthAnchor.constraint(equalToConstant: 220),
            usersButton.heightAnchor.constraint(equalToConstant: 50),
            
            cryptoButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cryptoButton.topAnchor.constraint(equalTo: usersButton.bottomAnchor, constant: 30),
            cryptoButton.widthAnchor.constraint(equalToConstant: 220),
            cryptoButton.heightAnchor.constraint(equalToConstant: 50),
        ])
    }
    
    @objc private func postsTapped() {
        navigationController?.pushViewController(PostsViewController(),animated: true)
    }
    
    @objc private func ratesTapped() {
        navigationController?.pushViewController(ExchangeRatesViewController(),animated: true)
    }
    
    @objc private func countriesTapped() {
        navigationController?.pushViewController(CountriesViewController(),animated: true)
    }
    @objc private func todosTapped() {
        navigationController?.pushViewController(TodosViewController(),animated: true)
    }
    
    @objc private func usersTapped() {
        navigationController?.pushViewController(UsersViewController(),animated: true)
    }
    
    @objc private func cryptoTapped() {
        navigationController?.pushViewController(CryptoViewController(),animated: true)
    }
}
