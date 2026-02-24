// Syntax/ TraumJobs/ JobAddView.swift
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
import SwiftData

// Project Section
// Create and save new jobs

// MARK: ╔═══[ TASK 2.2 #362 Job speichern ]══════════╗
// MARK: ║ Job Eingabeformular mit Speichern Funktion ║
// MARK: ╚════════════════════════════════════════════╝

struct JobAddView: View {
    // SwiftData model context for inserts
    @Environment(\.modelContext) private var modelContext

    // Input states for creating a new job
    @State private var title: String = ""
    @State private var details: String = ""
    @State private var salaryText: String = ""

    var body: some View {
        NavigationStack {
            Form {
                // Job title input
                TextField("Jobtitel", text: $title)

                // Job details input
                TextField("Beschreibung", text: $details)

                // Job salary input
                TextField("Gehalt", text: $salaryText)
                    .keyboardType(.decimalPad)

                // Save button creates and stores a new job
                Button("Speichern") {
                    saveJob()
                }
                .buttonStyle(.borderedProminent)
                .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .navigationTitle("Job hinzufuegen")
        }
    }

    // Creates job from input and inserts it into SwiftData
    private func saveJob() {
        let parsedSalary = Double(salaryText.replacingOccurrences(of: ",", with: ".")) ?? 0
        let newJob = Job(
            title: title,
            details: details,
            salary: parsedSalary
        )
        modelContext.insert(newJob)

        title = ""
        details = ""
        salaryText = ""
    }
}

#Preview {
    JobAddView()
        .modelContainer(for: Job.self, inMemory: true)
}
