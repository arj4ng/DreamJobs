// Syntax/ TraumJobs/ JobDetailView.swift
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
// Job details screen

struct JobDetailView: View {
    // Selected job passed from jobs list
    let job: Job

    var body: some View {
        NavigationStack {
            
            // MARK: ╔═══[ TASK 2.5 #365 Sheet für Job Details ]═╗
            // MARK: ║ Detailansicht für einen ausgewählten Job  ║
            // MARK: ╚═══════════════════════════════════════════╝
            
            List {
                // Main job information block
                Section("Job") {
                    Text(job.title)
                        .font(.headline)
                    Text(job.details)
                    Text("Gehalt: \(job.salary, format: .number)")
                }

                // Favorite state block
                Section("Favorit") {
                    Text(job.isFavorite ? "Ja" : "Nein")
                }

                // Skills block
                Section("Skills") {
                    if job.skills.isEmpty {
                        Text("Keine Skills zugeordnet")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(job.skills) { skill in
                            Text(skill.title)
                        }
                    }
                }
            }
            .navigationTitle("Job Details")
        }
    }
}

#Preview {
    let sampleJob = Job(title: "iOS Developer", details: "SwiftUI App entwickeln", salary: 65000)
    return JobDetailView(job: sampleJob)
}
