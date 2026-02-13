//
//  Post.swift
//  3buttonAPI
//
//  Created by Omkar Ranawade on 2/13/26.
//


import Foundation

struct Post: Codable {
    let userId: Int?
    let id: Int?
    let title: String?
    let body: String?
}
