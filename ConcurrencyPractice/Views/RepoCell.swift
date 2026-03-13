//
//  RepoCell.swift
//  ConcurrencyPractice
//
//  Created by Acoman on 13.03.2026.
//

import SwiftUI

struct RepoCell: View {
    let repo: GitHubRepo
    
    var body: some View {
        HStack {
            VStack {
                Text("\(repo.name)")
                    .frame(maxWidth: .infinity,alignment: .leading)
                    .foregroundStyle(Theme.repoBlue)
                    .fontWeight(.bold)
                Text(repo.isPrivate ? "Private" : "Public" )
                    .frame(maxWidth: .infinity,alignment: .leading)
                    .foregroundStyle(Theme.secondaryText)
                    .font(.caption2)
                    .fontWeight(.semibold)
            }
            HStack {
                Image(systemName: "star.fill")
                    .foregroundStyle(Theme.starYellow)
                Text("\(repo.stargazersCount)")
                    .foregroundStyle(Theme.secondaryText)
            }
        }
        .padding()
        .background(Theme.cardBackground)
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Theme.border, lineWidth: 1)
        )
    }
}

#Preview {
    RepoCell(repo: GitHubRepo(id: 1, name: "swift-concurrency-lab", stargazersCount: 42, isPrivate: false))
}
