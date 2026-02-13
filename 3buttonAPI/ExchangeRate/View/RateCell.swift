//
//  RateCell.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//


import UIKit

final class RateCell: UITableViewCell {
    
    static let identifier = "RateCell"
    
    private let currencyLabel = UILabel()
    private let valueLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle,reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        setupUI()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        currencyLabel.font = .systemFont(ofSize: 16, weight: .medium)
        valueLabel.font = .systemFont(ofSize: 16)
        valueLabel.textAlignment = .right
        
        [currencyLabel, valueLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            
            currencyLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            currencyLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            currencyLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
                        
            valueLabel.centerYAnchor.constraint(equalTo: currencyLabel.centerYAnchor),
            valueLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
                        
            currencyLabel.trailingAnchor.constraint(lessThanOrEqualTo: valueLabel.leadingAnchor, constant: -8)
        ])
    }
    
    func configure(currency: String, value: Double) {
        currencyLabel.text = currency
        valueLabel.text = String(format: "%.4f", value)
    }
}
