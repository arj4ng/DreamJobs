classDiagram
direction TB

class TraumJobsApp {
+startApp()
}

class ContentView {
+showHome()
}

class Job {
+title: String
+company: String
+isFavorite: Bool
}

class Skill {
+name: String
+level: Int
}

class AppSettings {
+username: String
+goalPerWeek: Int
}

class JobStore {
+addJob()
+deleteJob()
+getJobs()
}

class SkillStore {
+addSkill()
+getSkills()
}

class SettingsStore {
+saveSettings()
+loadSettings()
}

TraumJobsApp --> ContentView : shows
ContentView --> JobStore : uses
ContentView --> SkillStore : uses
ContentView --> SettingsStore : uses
JobStore --> Job : stores
SkillStore --> Skill : stores
SettingsStore --> AppSettings : stores
