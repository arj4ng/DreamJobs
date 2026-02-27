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

struct JobsView: View {
    // MARK: ╔═══[ TASK 2.3 #363 Jobs laden ]═══════════════════╗
    // MARK: ║ Gespeicherte Jobs aus SwiftData laden und zeigen ║
    // MARK: ╚══════════════════════════════════════════════════╝

    // MARK: ╔═══[ TASK 3.3 #372 Jobs und Favoriten sortieren ]════╗
    // MARK: ║    Jobs alphabetisch nach Titel sortiert laden      ║
    // MARK: ╚═════════════════════════════════════════════════════╝

    // Query loads all saved jobs from SwiftData
    @Query(sort: \Job.title, order: .forward) private var jobs: [Job]

    // Holds selected job for the details sheet
    @State private var selectedJob: Job?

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
                    
                    // MARK: ╔═══[ TASK 2.5 #365 Sheet für Job Details ]══════╗
                    // MARK: ║ Job Auswahl öffnet ein Sheet mit Detailansicht ║
                    // MARK: ╚════════════════════════════════════════════════╝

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

                    // MARK: ╔══[ TASK 3.1 #370 Swipe Action zum Favorisieren ]═╗
                    // MARK: ║    Jobs per Wischgeste als Favorit umschalten    ║
                    // MARK: ╚══════════════════════════════════════════════════╝
                    .swipeActions {
                        Button {
                            toggleFavorite(for: job)
                        } label: {
                            Label(
                                job.isFavorite ? "Nicht Favorit" : "Favorit",
                                systemImage: job.isFavorite ? "star.slash" : "star.fill"
                            )
                        }
                        .tint(job.isFavorite ? .gray : .yellow)
                    }
                }
            }
            .navigationTitle("Jobs")
            // Shows selected job details as sheet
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

    // Toggles favorite state for the selected job
    private func toggleFavorite(for job: Job) {
        job.isFavorite.toggle()
    }
}

#Preview {
    JobsView()
        .modelContainer(for: Job.self, inMemory: true)
}
