//
//  NetworkManager.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//

import Foundation

final class NetworkManager {
    
    static let shared = NetworkManager()
    private init() {}
    
    
    // MARK: - Posts
    func fetchPosts() async throws -> [Post] {
        
        guard let url = URL(string: APIConstants.postsURL) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse,
              http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode([Post].self, from: data)
    }
    
    // MARK: - Exchange Rates
    func fetchExchangeRates() async throws -> ExchangeRate {
        
        guard let url = URL(string: APIConstants.exchangeRatesURL) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse,
              http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode(ExchangeRate.self, from: data)
    }
    
    // MARK: - Countries
    func fetchCountries() async throws -> [Country] {
        
        guard let url = URL(string: APIConstants.countriesURL) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse,
              http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode([Country].self, from: data)
    }
    
    // MARK: - Users
    func fetchUsers() async throws -> [User] {
        
        guard let url = URL(string: APIConstants.userURL) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse,
              http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode([User].self, from: data)
    }
    
    //MARK: - todos
    func fetchTodos() async throws -> [Todo] {
        guard let url = URL(string: APIConstants.todoURL) else {
            throw URLError(.badURL)
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse,
              http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode([Todo].self, from: data)
    }
    
    //MARK: - Crypto
    func fetchCrypto() async throws -> Crypto? {
        guard let url = URL(string: APIConstants.cryptoURL) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse,
              http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode(Crypto?.self, from: data)
            
    }
    
}
