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

// MARK: ╔═══[ TASK 2.1 #361 Job Model erstellen ]══════╗
// MARK: ║ SwiftData Model Klasse mit Job Eigenschaften ║
// MARK: ╚══════════════════════════════════════════════╝
@Model
final class Job {
    // Required properties for the job entity
    var id: UUID
    var title: String
    var details: String
    var salary: Double

    init(
        id: UUID = UUID(),
        title: String,
        details: String,
        salary: Double
    ) {
        self.id = id
        self.title = title
        self.details = details
        self.salary = salary
    }
}
