//
//  GitHubRepos.swift
//  ConcurrencyPractice
//
//  Created by Acoman on 13.03.2026.
//

import Foundation


struct GitHubRepo: Codable, Identifiable {
    let id: Int
    let name: String
    let stargazersCount: Int
    let isPrivate: Bool
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case stargazersCount = "stargazers_count"
        case isPrivate = "private"
    }
}
