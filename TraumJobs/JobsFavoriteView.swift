// Syntax/ TraumJobs/ JobsFavoriteView.swift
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
// Favorite jobs list screen for TraumJobs

struct JobsFavoriteView: View {
    
    // MARK: ╔═══[ TASK 3.2 #371 Favoriten laden ]══════════╗
    // MARK: ║ Nur favorisierte Jobs aus SwiftData anzeigen ║
    // MARK: ╚══════════════════════════════════════════════╝

    // MARK: ╔═══[ TASK 3.3 #372 Jobs und Favoriten sortieren ]══╗
    // MARK: ║ Favoriten alphabetisch nach Titel sortiert laden  ║
    // MARK: ╚═══════════════════════════════════════════════════╝

    // Filtered query loads only favorite jobs
    @Query(
        filter: #Predicate<Job> { job in
            job.isFavorite == true
        },
        sort: \Job.title,
        order: .forward
    ) private var favoriteJobs: [Job]

    // Holds selected favorite job for detail sheet
    @State private var selectedJob: Job?

    var body: some View {
        NavigationStack {
            List {
                // Empty state for missing favorites
                if favoriteJobs.isEmpty {
                    Text("Noch keine Favoriten gespeichert")
                        .foregroundStyle(.secondary)
                }

                // Favorite jobs list with detail sheet access
                ForEach(favoriteJobs) { job in
                    Button {
                        selectedJob = job
                    } label: {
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
                    .buttonStyle(.plain)
                }
            }
            .navigationTitle("Favoriten")
            // Shows favorite job details as sheet
            .sheet(isPresented: Binding(
                get: { selectedJob != nil },
                set: { isPresented in
                    if !isPresented {
                        selectedJob = nil
                    }
                }
            )) {
                if let selectedJob {
                    JobDetailView(job: selectedJob)
                }
            }
        }
    }
}

#Preview {
    JobsFavoriteView()
        .modelContainer(for: [Job.self, Skill.self], inMemory: true)
}
