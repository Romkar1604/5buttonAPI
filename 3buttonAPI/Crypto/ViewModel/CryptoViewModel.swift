//
//  CryptoViewModel.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//


final class CryptoViewModel {
    
    var crypto: Crypto?
    var reloadTable: (() -> Void)?
    
    func fetchCrypto() {
        Task {
            do {
                crypto = try await NetworkManager.shared.fetchCrypto()
                reloadTable?()
            } catch {
                print("Crypto error:", error)
            }
        }
    }
}
