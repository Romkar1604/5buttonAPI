//
//  ExchangeRateResponse.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//


import Foundation

struct ExchangeRate: Codable {
    let success: Bool?
    let base: String?
    let rates: [String: Double]?
}

