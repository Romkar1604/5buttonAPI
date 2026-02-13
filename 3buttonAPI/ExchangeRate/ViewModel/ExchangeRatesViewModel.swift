//
//  ExchangeRatesViewModel.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//


final class ExchangeRatesViewModel {
    
    var exchange: ExchangeRate?
    var rateKeys: [String] = []
    var reloadTable: (() -> Void)?
    
    func fetchRates() {
        Task {
            do {
                exchange = try await NetworkManager.shared.fetchExchangeRates()
                rateKeys = exchange?.rates?.keys.sorted() ?? []
                reloadTable?()
            } catch {
                print("Rates error:", error)
            }
        }
    }
}
