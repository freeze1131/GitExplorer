//
//  ContentView.swift
//  ConcurrencyPractice
//
//  Created by Acoman on 9.03.2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var name: String = ""
    @State private var state: ViewState = .idle
    
    
    var body: some View {
        NavigationStack {
            ZStack {
                Theme.background
                    .ignoresSafeArea()
                
                switch state {
                case .idle:
                    VStack {
                        Image(systemName: "person.circle")
                            .font(.system(size: 60))
                            .foregroundStyle(Theme.secondaryText)
                        
                        Text("Git Explorer")
                            .font(.title)
                            .foregroundStyle(Theme.primaryText)
                        
                        Text("Search any GitHub profile")
                            .font(.subheadline)
                            .foregroundStyle(Theme.secondaryText)
                            .padding(.bottom, 24)
                        
                        TextField("Enter username", text: $name)
                            .foregroundStyle(Theme.primaryText)
                            .padding()
                            .background(Theme.cardBackground)
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Theme.border, lineWidth: 1)
                            )
                            .padding(.bottom, 8)
                            .padding(.horizontal)
                        
                        
                        Button(action: {
                            Task {
                                state = .loading
                                do {
                                    async let user = fetchUser(userName: name)
                                    async let repos = fetchRepos(userName: name)
                                    let (fetchedUser, fetchedRepos) = try await (user,repos)
                                    state = .success(fetchedUser,fetchedRepos)
                                }  catch let urlError as URLError {
                                    switch urlError.code {
                                    case .notConnectedToInternet:
                                        state = .error("No internet connection.")
                                    case .timedOut:
                                        state = .error("Request timed out. Try again.")
                                    case .badServerResponse:
                                        state = .error("User not found.")
                                    default:
                                        state = .error("Something went wrong. Try again.")
                                    }
                                } catch {
                                    state = .error("Something went wrong. Try again.")
                                }
                            }
                            
                        }) {
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundStyle(Color.white)
                                Text("Search")
                                    .font(.headline)
                                    .foregroundStyle(Color.white)
                                    .fontWeight(.bold)
                            }
                            
                        }
                        .disabled(name.isEmpty)
                        .opacity(name.isEmpty ? 0.5 : 1.0)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Theme.accentGreen)
                        .cornerRadius(10)
                        .padding(.horizontal)
                    }
                    .padding(.bottom,48)
                case .loading:
                    ProgressView()
                        .tint(Theme.primaryText)
                case .success(let user, let repos):
                    ProfileView(user: user, repos: repos, onBack: {
                        state = .idle
                    })
                case .error(let message):
                    VStack(spacing: 12) {
                        Image(systemName: "exclamationmark.triangle")
                            .font(.system(size: 48))
                            .foregroundStyle(.orange)
                        
                        Text(message)
                            .font(.headline)
                            .foregroundStyle(Theme.primaryText)
                            .multilineTextAlignment(.center)
                        
                        Text("Please check the username and try again.")
                            .font(.caption)
                            .foregroundStyle(Theme.secondaryText)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        
                        Button(action: { state = .idle }) {
                            HStack {
                                Image(systemName: "arrow.counterclockwise")
                                Text("Try Again")
                                    .fontWeight(.bold)
                            }
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(Theme.accentGreen)
                            .cornerRadius(10)
                            .padding(.horizontal, 30)
                        }
                        .padding(.top, 8)
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
