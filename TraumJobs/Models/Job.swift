// Syntax/ TraumJobs/ Models/Job.swift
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

import Foundation
import SwiftData

// Project Section
// Job model for TraumJobs

@Model
final class Job {
    
    // MARK: ╔═══[ TASK 2.1 #361 Job Model erstellen ]══════╗
    // MARK: ║ SwiftData Model Klasse mit Job Eigenschaften ║
    // MARK: ╚══════════════════════════════════════════════╝

    // Required properties for the job entity
    var id: UUID
    var title: String
    var details: String
    var salary: Double

    // MARK: ╔═══[ TASK 2.4 #364 Zusätzliche Eigenschaften ]══╗
    // MARK: ║ Favorit Status und Skills Beziehung hinzufügen ║
    // MARK: ╚════════════════════════════════════════════════╝

    // Additional properties for favorite and skills
    var isFavorite: Bool

    @Relationship(inverse: \Skill.jobs)
    var skills: [Skill]

    // MARK: ╔═══[ TASK 2.6 #366 Bild für Job speichern ]══════╗
    // MARK: ║   Job Bilddaten als zusätzliche Eigenschaft     ║
    // MARK: ╚═════════════════════════════════════════════════╝

    // Optional image data for selected job photo
    var imageData: Data?

    init(
        id: UUID = UUID(),
        title: String,
        details: String,
        salary: Double,
        isFavorite: Bool = false,
        skills: [Skill] = [],
        imageData: Data? = nil
    ) {
        self.id = id
        self.title = title
        self.details = details
        self.salary = salary
        self.isFavorite = isFavorite
        self.skills = skills
        self.imageData = imageData
    }
}
