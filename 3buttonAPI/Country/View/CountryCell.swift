//
//  CountryCell.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//


import UIKit

final class CountryCell: UITableViewCell {
    
    static let identifier = "CountryCell"
    
    private let nameLabel = UILabel()
    private let regionLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        setupUI()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        nameLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        
        regionLabel.font = .systemFont(ofSize: 14)
        regionLabel.textColor = .secondaryLabel
        
        [nameLabel, regionLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            
            nameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            regionLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 6),
            regionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            regionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            regionLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12)
        ])
    }
    
    func configure(with country: Country) {
        nameLabel.text = country.name?.common
        regionLabel.text = country.region
    }

}
