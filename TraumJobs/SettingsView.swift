// Syntax/ TraumJobs/ SettingsView.swift
// TraumJobs
//
// Created by Arjang Khademi on 24.02.2026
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
// Settings screen for TraumJobs app

struct SettingsView: View {
    // User profile settings (persisted)
    @AppStorage("username") private var username: String = ""
    @AppStorage("userEmail") private var userEmail: String = ""
    @AppStorage("userBirthDate") private var userBirthDateTimestamp: Double = Date.now.timeIntervalSince1970
    @AppStorage("userCity") private var userCity: String = ""

    // Notification settings (persisted)
    @AppStorage("notificationsEnabled") private var notificationsEnabled: Bool = false
    @AppStorage("notificationType") private var notificationType: String = "Alle"

    // App preferences (persisted)
    @AppStorage("appLanguage") private var appLanguage: String = "Deutsch"
    @AppStorage("appAppearance") private var appAppearance: String = "Hellmodus"
    @AppStorage("appFontSize") private var appFontSize: Double = 16

    // Controls simple notification-type sheet
    @State private var showNotificationSheet: Bool = false

    // Date binding mapped to timestamp in UserDefaults
    private var birthDate: Binding<Date> {
        Binding {
            Date(timeIntervalSince1970: userBirthDateTimestamp)
        } set: { newValue in
            userBirthDateTimestamp = newValue.timeIntervalSince1970
        }
    }

    var body: some View {
        NavigationStack {
            
            // MARK: ╔═══[ TASK 1.5 #356 - Settings Screen ]════════════╗
            // MARK: ║ App-Einstellungen anlegen und persistent sichern ║
            // MARK: ╚══════════════════════════════════════════════════╝
            
            Form {
                // General settings block
                Section("Allgemein") {
                    TextField("Username", text: $username)
                    TextField("User Email", text: $userEmail)
                        .keyboardType(.emailAddress)
                    DatePicker("Geburtsdatum", selection: birthDate, displayedComponents: .date)
                    TextField("Standort (Stadt)", text: $userCity)
                }

                // Notification settings block
                Section("Benachrichtigungen") {
                    Toggle("Benachrichtigungen aktiv", isOn: $notificationsEnabled)

                    Button("Benachrichtigungstyp auswählen") {
                        showNotificationSheet = true
                    }

                    Text("Aktuell: \(notificationType)")
                        .foregroundStyle(.secondary)
                }

                // App display settings block
                Section("Darstellung") {
                    Picker("Sprache", selection: $appLanguage) {
                        Text("Deutsch").tag("Deutsch")
                        Text("Englisch").tag("Englisch")
                        Text("Spanisch").tag("Spanisch")
                    }

                    Picker("Modus", selection: $appAppearance) {
                        Text("Hellmodus").tag("Hellmodus")
                        Text("Dunkelmodus").tag("Dunkelmodus")
                    }

                    HStack {
                        Text("Schriftgrösse")
                        Spacer()
                        Text("\(Int(appFontSize))")
                            .foregroundStyle(.secondary)
                    }

                    Slider(value: $appFontSize, in: 12...28, step: 1)
                }
            }
            .navigationTitle("Einstellungen")
            // Sheet with selectable notification type
            .sheet(isPresented: $showNotificationSheet) {
                NavigationStack {
                    Form {
                        Section("Benachrichtigungstyp") {
                            Button("Alle") {
                                notificationType = "Alle"
                                showNotificationSheet = false
                            }
                            Button("Nur wichtige") {
                                notificationType = "Nur wichtige"
                                showNotificationSheet = false
                            }
                            Button("Keine") {
                                notificationType = "Keine"
                                showNotificationSheet = false
                            }
                        }
                    }
                    .navigationTitle("Auswahl")
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}
