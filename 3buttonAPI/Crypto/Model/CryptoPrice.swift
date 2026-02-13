//
//  CryptoPrice.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//


import Foundation

struct Crypto: Codable {
    let bitcoin: Coin?
    let ethereum: Coin?
}

struct Coin: Codable {
    let usd: Double?
}
