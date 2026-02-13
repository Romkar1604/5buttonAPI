//
//  CountriesViewModel.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//


final class CountriesViewModel {
    
    var countries: [Country] = []
    var reloadTable: (() -> Void)?
    
    func fetchCountries() {
        Task {
            do {
                countries = try await NetworkManager.shared.fetchCountries()
                reloadTable?()
            } catch {
                print("Countries error:", error)
            }
        }
    }
}
