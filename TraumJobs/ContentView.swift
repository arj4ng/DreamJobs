// Syntax/ TraumJobs/ ContentView.swift
// TraumJobs
//
// Created by Arjang Khademi on 22.02.2026
/*
  ╔════════════════════════════════════════════════════════╗
  ║  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗  ║
  ║ ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝  ║
  ║ ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗ ║
  ║ ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║ ║
  ║ ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝ ║
  ║ ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝  ║
  ╚═════════════════════════════════════════ [ DEV TAG ] ══╝
*/

import SwiftUI

// Project Section
// ContentView for TraumJobs

// UserDefaults key for username persistence
private enum DefaultsKey {
    static let username = "username"
}

struct ContentView: View {
    
    // MARK: ╔═══[ TASK 1.4 #355 - Username speichern ]═════════╗
    // MARK: ║ Eingabe und persistente Speicherung mit Defaults ║
    // MARK: ╚══════════════════════════════════════════════════╝

    // State for editable username text
    @State private var username: String = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                // Title block
                Text("TraumJobs")
                    .font(.largeTitle.bold())

                // Username input block
                TextField("Username eingeben", text: $username)
                    .textFieldStyle(.roundedBorder)
                    .submitLabel(.done)
                    .onSubmit {
                        saveUsername()
                    }

                // Save action block
                Button("Username speichern") {
                    saveUsername()
                }
                .buttonStyle(.borderedProminent)

                // Username status block
                if username.isEmpty {
                    Text("Noch kein Username gespeichert.")
                        .foregroundStyle(.secondary)
                } else {
                    Text("Gespeichert: \(username)")
                        .foregroundStyle(.secondary)
                }

                // Settings navigation block
                NavigationLink("Zu den Einstellungen") {
                    SettingsView()
                }
                .buttonStyle(.bordered)
                .padding(.top, 8)

                // MARK: ╔═══[ TASK 3.2 #371 Favoriten laden ]════════╗
                // MARK: ║ Navigation zur separaten Favoriten Ansicht ║
                // MARK: ╚════════════════════════════════════════════╝

                // Favorites navigation block
                NavigationLink("Zu den Favoriten") {
                    JobsFavoriteView()
                }
                .buttonStyle(.bordered)
            }
            .padding()
            .navigationTitle("Start")
            // Load saved username on app start
            .onAppear {
                loadUsername()
            }
        }
    }

    // Save username to UserDefaults
    private func saveUsername() {
        UserDefaults.standard.set(username, forKey: DefaultsKey.username)
    }

    // Load username from UserDefaults
    private func loadUsername() {
        username = UserDefaults.standard.string(forKey: DefaultsKey.username) ?? ""
    }
}

#Preview {
    ContentView()
}
