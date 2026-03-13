//
//  ProfileView.swift
//  ConcurrencyPractice
//
//  Created by Acoman on 13.03.2026.
//

import SwiftUI

struct ProfileView: View {
    
    let user: GitHubUser
    let repos: [GitHubRepo]
    let onBack: () -> Void
    
    var body: some View {
        VStack {
                AsyncImage(url: URL(string: user.avatarURL)) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Circle().fill(Color.gray.opacity(0.3))
                }
                .frame(width: 150, height: 100)
                .clipShape(Circle())
            
            Text("\(user.login)")
                .foregroundStyle(Theme.repoBlue)
                .fontWeight(.bold)
            
            Text("\(user.followers) followers")
                .foregroundStyle(Theme.secondaryText)
                .fontWeight(.semibold)
                .font(.caption)
            
            if repos.isEmpty {
                VStack(spacing: 12) {
                    Spacer()
                    Image(systemName: "tray")
                        .font(.system(size: 48))
                        .foregroundStyle(Theme.secondaryText)
                    
                    Text("No repositories")
                        .font(.headline)
                        .foregroundStyle(Theme.primaryText)
                    
                    Text("This user hasn't created any public repos yet.")
                        .font(.caption)
                        .foregroundStyle(Theme.secondaryText)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                Spacer()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List(repos) { repo in
                    RepoCell(repo: repo)
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                }
                .scrollContentBackground(.hidden)
            }
            
            
        }
        .padding(.top,16)
        .background(Theme.background)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(Theme.repoBlue)
                }
            }
        }
    }
        
    
}

#Preview {
    ProfileView(
        user: GitHubUser(
            id: 1,
            login: "freeze1131",
            avatarURL: "https://avatars.githubusercontent.com/u/84195122?v=4",
            publicRepos: 3,
            followers: 0
        ),
        repos: [
            GitHubRepo(id: 1, name: "swift-concurrency-lab", stargazersCount: 42, isPrivate: false),
            GitHubRepo(id: 2, name: "MarketUI", stargazersCount: 17, isPrivate: false),
            GitHubRepo(id: 3, name: "NewsReader", stargazersCount: 8, isPrivate: true)
        ],
        onBack: {}
    )
}
