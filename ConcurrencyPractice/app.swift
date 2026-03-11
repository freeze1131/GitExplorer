//
//  app.swift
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


func fetchUser (userName: String) async throws -> GitHubUser {
    let urlString = "https://api.github.com/users/\(userName)"
    guard let url = URL(string: urlString) else {
        throw URLError(.badURL)
    }
    
    let (data, response) = try await URLSession.shared.data(from: url)
   
    guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
        throw URLError(.badServerResponse)
    }
    
    return try JSONDecoder().decode(GitHubUser.self, from: data )
}


//func fetchUser(userName: String, completion: @escaping (Result<GitHubUser, Error>) -> Void) {
//    let urlString = "https://api.github.com/users/\(userName)"
//    guard let url = URL(string: urlString) else {
//        completion(.failure(URLError(.badURL)))
//        return
//    }
//    
//    URLSession.shared.dataTask(with: url) { data, response, error in
//        if let error = error {
//            completion(.failure(error))
//            return
//        }
//        guard let httpResponse = response as? HTTPURLResponse,
//              httpResponse.statusCode == 200 else {
//            completion(.failure(URLError(.badServerResponse)))
//            return
//        }
//        guard let data = data else {
//            completion(.failure(URLError(.zeroByteResource)))
//            return
//        }
//        do {
//            let user = try JSONDecoder().decode(GitHubUser.self, from: data)
//            completion(.success(user))
//        } catch {
//            completion(.failure(error))
//        }
//    }.resume()
//}

