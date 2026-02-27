// Syntax/ TraumJobs/ Models/Skill.swift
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
// Skill model for TraumJobs

@Model
final class Skill {
    
    // MARK: ╔═══[ TASK 2.4 #364 Skill Beziehung für Job ]════╗
    // MARK: ║ Einfaches Skill Model für Job Skills Zuordnung ║
    // MARK: ╚════════════════════════════════════════════════╝

    // Basic properties for a skill
    var id: UUID
    var title: String

    @Relationship
    var jobs: [Job]

    init(
        id: UUID = UUID(),
        title: String,
        jobs: [Job] = []
    ) {
        self.id = id
        self.title = title
        self.jobs = jobs
    }
}
