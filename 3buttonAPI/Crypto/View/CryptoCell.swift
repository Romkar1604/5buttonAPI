//
//  CryptoCell.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//

import UIKit

final class CryptoCell: UITableViewCell {
    
    static let identifier = "CryptoCell"
    
    private let nameLabel = UILabel()
    private let priceLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle,reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupUI() {
        nameLabel.font = .systemFont(ofSize: 16, weight: .bold)
        priceLabel.font = .systemFont(ofSize: 16)
        priceLabel.textAlignment = .right
        
        [nameLabel, priceLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            nameLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            
            priceLabel.centerYAnchor.constraint(equalTo: nameLabel.centerYAnchor),
            priceLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
    }
    
    func configure(name: String, price: Double) {
        nameLabel.text = name
        priceLabel.text = "$\(price)"
    }
}

