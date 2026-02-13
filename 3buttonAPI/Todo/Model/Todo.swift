//
//  Todo.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//


import Foundation

struct Todo: Codable {
    let userId: Int?
    let id: Int?
    let title: String?
    let completed: Bool?
}
