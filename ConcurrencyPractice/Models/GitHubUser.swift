//
//  GitHubUser.swift
//  ConcurrencyPractice
//
//  Created by Acoman on 11.03.2026.
//

import Foundation

struct GitHubUser: Codable, Identifiable {
    let id: Int
    let login: String
    let avatarURL: String
    let publicRepos: Int
    let followers: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case login
        case avatarURL = "avatar_url"
        case publicRepos = "public_repos"
        case followers
    }
}
