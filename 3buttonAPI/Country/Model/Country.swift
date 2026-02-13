//
//  Country.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//


import Foundation

struct Country: Codable {
    let name: Name?
    let region: String?
}

struct Name: Codable {
    let common: String?
}
