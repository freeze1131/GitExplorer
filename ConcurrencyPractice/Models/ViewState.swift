//
//  ViewStates.swift
//  ConcurrencyPractice
//
//  Created by Acoman on 13.03.2026.
//

import Foundation


enum ViewState {
    case loading
    case idle
    case success(GitHubUser, [GitHubRepo])
    case error(String)
}
