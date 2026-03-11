//
//  GitHubUser.swift
//  ConcurrencyPractice
//
//  Created by Acoman on 11.03.2026.
//

import Foundation

struct GitHubUser: Codable {
    let login: String
    let publicRepos: Int
    let followers: Int
    
    enum CodingKeys: String, CodingKey {
        case login
        case publicRepos = "public_repos"
        case followers
    }
}
