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
import UIKit

// Project Section
// Create and save new jobs

struct JobAddView: View {
    // SwiftData model context for inserts
    @Environment(\.modelContext) private var modelContext

    // Input states for creating a new job
    @State private var title: String = ""
    @State private var details: String = ""
    @State private var salaryText: String = ""

    // Image selection states
    @State private var selectedImage: UIImage?
    @State private var showImagePicker: Bool = false

    var body: some View {
        NavigationStack {
            // MARK: ╔═══[ TASK 2.2 #362 Job speichern ]══════════╗
            // MARK: ║ Job Eingabeformular mit Speichern Funktion ║
            // MARK: ╚════════════════════════════════════════════╝
            Form {
                // Job title input
                TextField("Jobtitel", text: $title)

                // Job details input
                TextField("Beschreibung", text: $details)

                // Job salary input
                TextField("Gehalt", text: $salaryText)
                    .keyboardType(.decimalPad)

                // MARK: ╔═══[ TASK 2.6 #366 Bild für Job speichern ]══╗
                // MARK: ║ Bild auswählen und zusammen mit Job sichern ║
                // MARK: ╚═════════════════════════════════════════════╝

                // Image preview block
                if let selectedImage {
                    Image(uiImage: selectedImage)
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: 180)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }

                // Open image picker dialog
                Button("Bild auswählen") {
                    showImagePicker = true
                }

                // Save button creates and stores a new job
                Button("Speichern") {
                    saveJob()
                }
                .buttonStyle(.borderedProminent)
                .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .navigationTitle("Job hinzufügen")
            // Shows image picker in a sheet
            .sheet(isPresented: $showImagePicker) {
                ImagePicker(selectedImage: $selectedImage)
            }
        }
    }

    // Creates job from input and inserts it into SwiftData
    private func saveJob() {
        let parsedSalary = Double(salaryText.replacingOccurrences(of: ",", with: ".")) ?? 0
        let imageData = selectedImage?.jpegData(compressionQuality: 0.8)

        let newJob = Job(
            title: title,
            details: details,
            salary: parsedSalary,
            imageData: imageData
        )
        modelContext.insert(newJob)

        title = ""
        details = ""
        salaryText = ""
        selectedImage = nil
    }
}

#Preview {
    JobAddView()
        .modelContainer(for: [Job.self, Skill.self], inMemory: true)
}
