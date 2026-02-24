// Syntax/ TraumJobs/ JobsView.swift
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
// Jobs list screen for TraumJobs

// MARK: ╔═══[ TASK 2.3 #363 Jobs laden ]═══════════════════╗
// MARK: ║ Gespeicherte Jobs aus SwiftData laden und zeigen ║
// MARK: ╚══════════════════════════════════════════════════╝

struct JobsView: View {
    // Query loads all saved jobs from SwiftData
    @Query private var jobs: [Job]

    var body: some View {
        NavigationStack {
            List {
                // Empty state when no jobs are saved yet
                if jobs.isEmpty {
                    Text("Noch keine Jobs gespeichert")
                        .foregroundStyle(.secondary)
                }

                // List rows for all saved jobs
                ForEach(jobs) { job in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(job.title)
                            .font(.headline)

                        Text(job.details)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        Text("Gehalt: \(job.salary, format: .number)")
                            .font(.footnote)
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("Jobs")
        }
    }
}

#Preview {
    JobsView()
        .modelContainer(for: Job.self, inMemory: true)
}
