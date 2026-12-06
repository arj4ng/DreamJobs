<div align="center">

# 💼 DreamJobs

### Native iOS Job Management & Career Organization

A SwiftUI application exploring persistent data management, relational data modeling, personalized settings and native iOS framework integration.

<br>

![Swift](https://img.shields.io/badge/Swift-5.0-F05138?style=for-the-badge&logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-007AFF?style=for-the-badge&logo=swift&logoColor=white)
![SwiftData](https://img.shields.io/badge/SwiftData-5856D6?style=for-the-badge)
![UIKit](https://img.shields.io/badge/UIKit-147EFB?style=for-the-badge)

![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20iPadOS-181717?style=flat-square&logo=apple)
![Deployment](https://img.shields.io/badge/iOS-18.0+-blue?style=flat-square)
![Version](https://img.shields.io/badge/Version-1.0-5856D6?style=flat-square)
![Dependencies](https://img.shields.io/badge/External%20Dependencies-0-22C55E?style=flat-square)
![Project](https://img.shields.io/badge/Project-Educational-orange?style=flat-square)

<br>

**Overview · Features · Architecture · Data Model · Persistence · Getting Started**

</div>

---

## Overview

DreamJobs, originally developed under the name **TraumJobs**, is a native iOS job organization prototype developed during my mobile application development training at Syntax Institut in February 2026.

The project marks a transition from temporary, state-driven SwiftUI applications toward persistent application data using Apple's SwiftData framework.

Its implementation explores job management, favorite collections, relationships between jobs and professional skills, image selection and personalized application settings.

<div align="center">

| Data Models | Main Feature Views | Persistence Technologies | Development Commits |
|:---:|:---:|:---:|:---:|
| **2** | **6** | **2** | **15** |
| Job & Skill | Modular SwiftUI | SwiftData & UserDefaults | Original history |

</div>

> The repository represents an educational implementation. Individual features are developed, but the complete application navigation and production persistence configuration still require integration.

---

## Feature Highlights

<table>
<tr>
<td width="50%" valign="top">

### 💼 Job Management

- Structured job creation form
- Job titles and descriptions
- Salary information
- Alphabetically sorted job queries
- Dedicated job detail sheets

</td>
<td width="50%" valign="top">

### ⭐ Favorites

- Swipe-based favorite interaction
- Persistent favorite property
- Predicate-based filtering
- Dedicated favorites collection
- Shared job data model

</td>
</tr>
<tr>
<td valign="top">

### 🗄️ Persistent Data

- SwiftData model classes
- Model context insertion
- Declarative data queries
- Bidirectional model relationships
- In-memory preview containers

</td>
<td valign="top">

### 🧩 Skills & Relationships

- Dedicated Skill entity
- Job-to-skill associations
- Inverse relationship declaration
- Many-to-many data modeling
- Associated skill presentation

</td>
</tr>
<tr>
<td valign="top">

### 🖼️ Image Integration

- Native photo library picker
- UIKit and SwiftUI interoperability
- Selected image preview
- JPEG compression
- Optional binary image storage

</td>
<td valign="top">

### ⚙️ Personalization

- Persistent user profile fields
- Notification preferences
- Language preferences
- Appearance preferences
- Adjustable font-size preference

</td>
</tr>
</table>

---

## Application Architecture

The project follows a component-based SwiftUI architecture with separate data models, feature views and persistence mechanisms.

```mermaid
flowchart TD
    A[TraumJobsApp] --> B[ContentView]

    B --> C[SettingsView]
    B --> D[JobsFavoriteView]

    E[JobsView] --> F[JobDetailView]
    D --> F

    G[JobAddView] --> H[ImagePicker]

    E -. Query .-> I[(SwiftData)]
    D -. Filtered Query .-> I
    G -. Model Context .-> I

    B --> J[(UserDefaults)]
    C --> J

    I --> K[Job Model]
    I --> L[Skill Model]

    K <--> L

    classDef root fill:#5856D6,color:#fff,stroke:#5856D6
    classDef storage fill:#007AFF,color:#fff,stroke:#007AFF

    class A,B root
    class I,J storage
```

The diagram illustrates implemented components and their intended persistence connections. Job creation and the complete jobs list are not yet connected to the root navigation.

### Architectural Responsibilities

| Layer | Responsibility |
|---|---|
| Application | Application entry point and root view |
| Models | Persistent job and skill entities |
| Presentation | Forms, lists, settings and detail views |
| Persistence | SwiftData queries and model context |
| Preferences | UserDefaults and AppStorage |
| Platform Integration | UIKit photo library picker |

---

## Data Modeling

The application introduces two persistent SwiftData model classes connected through an inverse relationship.

```mermaid
erDiagram
    JOB }o--o{ SKILL : requires

    JOB {
        UUID id
        String title
        String details
        Double salary
        Bool isFavorite
        Data imageData
    }

    SKILL {
        UUID id
        String title
    }
```

### Job Model

The Job entity represents an individual career opportunity.

| Property | Type | Purpose |
|---|---|---|
| id | UUID | Unique identifier |
| title | String | Job title |
| details | String | Job description |
| salary | Double | Salary value |
| isFavorite | Bool | Favorite status |
| skills | [Skill] | Associated skills |
| imageData | Data? | Optional JPEG image |

### Skill Model

The Skill entity represents a professional competency that can be associated with multiple jobs.

| Property | Type | Purpose |
|---|---|---|
| id | UUID | Unique identifier |
| title | String | Skill name |
| jobs | [Job] | Associated jobs |

### SwiftData Relationships

The relationship is explicitly connected through an inverse property:

```swift
@Relationship(inverse: \Skill.jobs)
var skills: [Skill]
```

The corresponding Skill model contains:

```swift
@Relationship
var jobs: [Job]
```

This structure demonstrates how reusable entities can be associated with multiple records without duplicating their underlying data.

---

## SwiftData Persistence

Unlike earlier projects that primarily relied on temporary SwiftUI state, DreamJobs introduces persistent model classes and declarative database queries.

### Model Declaration

```swift
@Model
final class Job {
    var id: UUID
    var title: String
    var details: String
    var salary: Double
    var isFavorite: Bool

    @Relationship(inverse: \Skill.jobs)
    var skills: [Skill]

    var imageData: Data?
}
```

### Inserting Records

The job creation screen accesses SwiftData through the environment:

```swift
@Environment(\.modelContext)
private var modelContext
```

New job objects are inserted into the model context:

```swift
modelContext.insert(newJob)
```

### Sorted Queries

The jobs screen declares an alphabetically sorted query:

```swift
@Query(sort: \Job.title, order: .forward)
private var jobs: [Job]
```

### Filtered Queries

The favorites screen retrieves only records marked as favorites:

```swift
@Query(
    filter: #Predicate<Job> { job in
        job.isFavorite == true
    },
    sort: \Job.title,
    order: .forward
)
private var favoriteJobs: [Job]
```

This demonstrates declarative filtering and sorting directly within the persistence framework.

### Persistence Workflow

```mermaid
sequenceDiagram
    actor User
    participant Form as JobAddView
    participant Context as ModelContext
    participant Store as SwiftData
    participant List as JobsView

    User->>Form: Enter job information
    User->>Form: Save job
    Form->>Form: Parse salary and image
    Form->>Context: Insert Job
    Context->>Store: Persist through configured container
    Store-->>List: Update query results
```

The workflow requires a correctly configured application-level model container.

---

## Favorites System

Favorites are represented directly within the persistent Job model rather than maintained as a separate duplicate collection.

```mermaid
flowchart LR
    A[Job List] --> B[Swipe Action]
    B --> C[Toggle isFavorite]
    C --> D[Job Model]
    D --> E[Filtered SwiftData Query]
    E --> F[Favorites View]
```

The interaction modifies the existing model:

```swift
private func toggleFavorite(for job: Job) {
    job.isFavorite.toggle()
}
```

This design allows the main collection and favorites collection to reference the same underlying records.

---

## User Preferences

DreamJobs explores two approaches to lightweight local persistence.

| Technology | Usage |
|---|---|
| UserDefaults | Explicit username loading and saving |
| AppStorage | Reactive settings persistence |
| SwiftData | Structured job and skill records |

### Persistent Settings

<table>
<tr>
<th>Category</th>
<th>Stored Preferences</th>
</tr>
<tr>
<td>👤 Profile</td>
<td>Username, email, birth date and city</td>
</tr>
<tr>
<td>🔔 Notifications</td>
<td>Enabled state and notification type</td>
</tr>
<tr>
<td>🌐 Language</td>
<td>German, English and Spanish selections</td>
</tr>
<tr>
<td>🎨 Appearance</td>
<td>Light and dark mode selections</td>
</tr>
<tr>
<td>🔤 Typography</td>
<td>Font-size preference from 12 to 28</td>
</tr>
</table>

Example:

```swift
@AppStorage("username")
private var username: String = ""

@AppStorage("notificationsEnabled")
private var notificationsEnabled: Bool = false

@AppStorage("appFontSize")
private var appFontSize: Double = 16
```

### Custom Date Binding

The birth date is stored as a Unix timestamp and converted into a SwiftUI-compatible Date binding.

```swift
private var birthDate: Binding<Date> {
    Binding {
        Date(timeIntervalSince1970: userBirthDateTimestamp)
    } set: { newValue in
        userBirthDateTimestamp = newValue.timeIntervalSince1970
    }
}
```

This demonstrates custom bindings between UI controls and differently represented stored values.

Language, appearance, typography and notification settings are stored preferences. Their corresponding system-wide behaviors are not yet implemented.

---

## Native Image Integration

The project integrates UIKit's image picker into SwiftUI through `UIViewControllerRepresentable`.

```mermaid
flowchart LR
    A[SwiftUI Form] --> B[ImagePicker]
    B --> C[UIImagePickerController]
    C --> D[Coordinator]
    D --> E[UIImage Binding]
    E --> F[JPEG Compression]
    F --> G[Job.imageData]
```

### UIKit Bridge

```swift
struct ImagePicker: UIViewControllerRepresentable {
    @Binding var selectedImage: UIImage?
}
```

The coordinator implements the native image picker delegate protocols:

```swift
final class Coordinator:
    NSObject,
    UINavigationControllerDelegate,
    UIImagePickerControllerDelegate {
    // Delegate implementation
}
```

Selected images are converted into JPEG data before insertion:

```swift
let imageData = selectedImage?.jpegData(
    compressionQuality: 0.8
)
```

The creation form displays a preview of the selected image. The stored image is not yet rendered in the job detail screen.

---

## Application Screens

| Screen | Component | Responsibility |
|---|---|---|
| Home | ContentView | Username management and navigation |
| Job Creation | JobAddView | Job information and image input |
| Jobs | JobsView | Sorted job collection and favorite actions |
| Favorites | JobsFavoriteView | Filtered favorite collection |
| Job Details | JobDetailView | Job information and associated skills |
| Settings | SettingsView | Persistent user preferences |
| Photo Picker | ImagePicker | Native photo library integration |

### Navigation Structure

```mermaid
flowchart TD
    A[Home] --> B[Settings]
    A --> C[Favorites]
    B --> D[Notification Type Sheet]
    C --> E[Job Detail Sheet]

    F[Jobs List] --> E
    G[Add Job] --> H[Photo Picker]

    classDef pending fill:#F59E0B,color:#fff,stroke:#F59E0B
    class F,G pending
```

The orange components are implemented feature views awaiting integration into the root navigation.

---

## UML Documentation

The original project includes a UML diagram and its accompanying source documentation.

<div align="center">

<img src="TraumJobs/TraumJob%20UML.png" alt="Original DreamJobs UML diagram" width="850">

<sub>Original architectural documentation created during development.</sub>

</div>

The accompanying UML source is available in [UML Code.md](TraumJobs/UML%20Code.md).

---

## Technical Stack

| Technology | Application |
|---|---|
| Swift | Native application development |
| SwiftUI | Declarative user interfaces |
| SwiftData | Persistent model management |
| Foundation | UUID, Date, Data and UserDefaults |
| UIKit | Native image selection |
| AppStorage | Persistent reactive preferences |
| SF Symbols | Native interface iconography |
| Xcode | Development and build environment |

### Build Configuration

| Configuration | Value |
|---|---|
| Minimum iOS Version | 18.0 |
| Swift Language Mode | 5.0 |
| Marketing Version | 1.0 |
| Device Families | iPhone and iPad |
| External Dependencies | None identified |
| Project File | TraumJobs.xcodeproj |

---

## Project Structure

```text
TraumJobs/
│
├── TraumJobsApp.swift
├── ContentView.swift
│
├── Models/
│   ├── Job.swift
│   └── Skill.swift
│
├── JobAddView.swift
├── JobsView.swift
├── JobsFavoriteView.swift
├── JobDetailView.swift
├── SettingsView.swift
├── ImagePicker.swift
│
├── Assets.xcassets/
├── Preview Content/
│
├── TraumJob UML.png
└── UML Code.md
```

---

## Development Journey

The original Git history documents the incremental implementation of the application.

| Phase | Development Focus |
|---|---|
| 01 | Application setup and UML documentation |
| 02 | UserDefaults username persistence |
| 03 | Persistent application settings |
| 04 | SwiftData model implementation |
| 05 | Job creation and query-based lists |
| 06 | Job and skill relationships |
| 07 | Job detail presentation |
| 08 | UIKit image picker integration |
| 09 | Favorites filtering |
| 10 | Alphabetical sorting |

<details>
<summary><strong>Development ticket references</strong></summary>

<br>

| Ticket | Implementation |
|---|---|
| #355 | Username persistence |
| #356 | Settings screen |
| #361 | SwiftData Job model |
| #362 | Job creation form |
| #363 | Loading saved jobs |
| #364 | Job and Skill relationship |
| #365 | Job detail sheet |
| #366 | Image selection and storage |
| #370 | Swipe-based favorite interaction |
| #371 | Filtered favorites collection |
| #372 | Alphabetical query sorting |

</details>

---

## Technical Concepts Demonstrated

- Declarative SwiftUI development
- Persistent model classes using macros
- Many-to-many data relationships
- Inverse relationship declarations
- Environment-based model context access
- Predicate-based data filtering
- Declarative sorting
- Reactive application preferences
- Custom SwiftUI bindings
- UIKit interoperability
- Coordinator and delegate patterns
- Binary image data processing
- Modal presentation
- In-memory preview configurations
- UML-based application planning

---

## Getting Started

### Requirements

- macOS with a compatible Xcode installation
- iOS 18 SDK or newer
- iOS Simulator or compatible physical device

### Clone the Repository

```bash
git clone https://github.com/arj4ng/DreamJobs.git
cd DreamJobs
```

### Open the Project

```bash
open TraumJobs.xcodeproj
```

Select the TraumJobs scheme, choose an iOS Simulator and press **Command + R**.

### SwiftData Integration

The individual SwiftData feature views include model definitions, queries and insertion logic.

However, the current application entry point does not attach a shared model container. Completing the application-level configuration requires integrating a container such as:

```swift
import SwiftUI
import SwiftData

@main
struct TraumJobsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Job.self, Skill.self])
    }
}
```

This example documents a remaining integration step rather than the current source implementation.

---

## Project Scope & Future Improvements

DreamJobs is an educational job organization prototype, not an external job search platform or production recruitment system.

Potential improvements include:

- Application-level SwiftData container configuration
- Complete navigation between job management screens
- Editing and deleting saved jobs
- Skill creation and assignment interface
- Rendering stored images in job details
- Improved salary validation and currency formatting
- Modern PhotosPicker integration
- Functional localization
- Application-wide appearance settings
- Notification scheduling
- Persistence error handling
- Automated unit and UI tests

---

## Author

<div align="center">

### Arjang Khademi

**Software Developer | Mobile Development | UI/UX**

Developed during mobile application development training at Syntax Institut.

[![GitHub](https://img.shields.io/badge/GitHub-arj4ng-181717?style=for-the-badge&logo=github)](https://github.com/arj4ng)

<br>

*Exploring the transition from reactive interfaces to persistent, data-driven native applications.*

</div>
