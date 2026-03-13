//
//  async.swift
//  ConcurrencyPractice
//
//  Created by Acoman on 11.03.2026.
//

import Foundation


func fetchUser (userName: String) async throws -> GitHubUser {
    
    let urlString = "https://api.github.com/users/\(userName)"
    guard let url = URL(string: urlString) else {
        throw URLError(.badURL)
    }
    
    print("[NetworkManager] request URL: \(url)")
    
    let (data, response) = try await URLSession.shared.data(from: url)
    
    print("[NetworkManager] data received: \(String(decoding: data, as: UTF8.self))")
    print("[NetworkManager] response received: \(response)")
   
    guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
        
        throw URLError(.badServerResponse)
    }
    print("[NetworkManager] status code: \(httpResponse.statusCode)")
    return try JSONDecoder().decode(GitHubUser.self, from: data )
}


func fetchRepos(userName: String) async throws -> [GitHubRepo] {
    let urlString = "https://api.github.com/users/\(userName)/repos"
    guard let url = URL(string: urlString) else {
        throw URLError(.badURL)
    }
    
    let (data, response) = try await URLSession.shared.data(from:url)
    
    guard let httpResponseCode = response as? HTTPURLResponse, httpResponseCode.statusCode == 200 else {
        throw URLError(.badServerResponse)
    }
    
    return try JSONDecoder().decode([GitHubRepo].self, from: data)
}
