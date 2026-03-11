//
//  ContentView.swift
//  ConcurrencyPractice
//
//  Created by Acoman on 9.03.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var name: String = ""
    @State private var user: GitHubUser?
    @State private var errorMessage: String?
    var body: some View {
        
        VStack {
            TextField("Enter your name", text: $name) // The TextField with a placeholder and binding
                .padding()
                .textFieldStyle(RoundedBorderTextFieldStyle())
            Button("Fetch Data for user") {
                Task {
                    do {
                        user = try await fetchUser(userName: name)
                    } catch {
                        errorMessage = error.localizedDescription
                        print(errorMessage)
                    }
                }
            }
            VStack {
                Text("Username is: \(user?.followers)")
                Text("Login is: \(user?.login)")
                Text("Public repos are: \(user?.publicRepos)")
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
