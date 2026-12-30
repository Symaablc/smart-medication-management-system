<div align="center">

# 💊 Smart Medication Management System

### Embedded Systems • Medical Electronics • IoT • Mobile Application

![Status](https://img.shields.io/badge/Status-In%20Development-8B5CF6?style=for-the-badge)
![Research](https://img.shields.io/badge/Research-T%C3%9CB%C4%B0TAK%202209--A-0891B2?style=for-the-badge)
[![Release](https://img.shields.io/github/v/release/Symaablc/smart-medication-management-system?style=for-the-badge&color=238636)](https://github.com/Symaablc/smart-medication-management-system/releases)

[![Flutter CI](https://github.com/Symaablc/smart-medication-management-system/actions/workflows/flutter-ci.yml/badge.svg?branch=main)](https://github.com/Symaablc/smart-medication-management-system/actions/workflows/flutter-ci.yml)

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![ESP32](https://img.shields.io/badge/ESP32-E7352C?style=for-the-badge&logo=espressif&logoColor=white)
![C++](https://img.shields.io/badge/C%2B%2B-00599C?style=for-the-badge&logo=cplusplus&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)

**An interdisciplinary engineering project combining embedded systems, medical electronics, IoT and mobile application development.**

[Project Overview](#-project-overview) •
[Architecture](#-target-system-architecture) •
[Features](#-current-application-features) •
[Testing](#-testing-and-validation) •
[Roadmap](#-development-roadmap)

</div>

---

## 📖 Project Overview

The Smart Medication Management System is an academic research and engineering prototype designed to support medication adherence through scheduled reminders, automated medication dispensing and remote monitoring.

The system primarily targets elderly individuals and patients who require assistance with regular medication management.

The project combines:

- Embedded software development
- Electronic hardware design
- Mechanical dispensing mechanisms
- Mobile application development
- IoT communication
- Software testing and validation

This repository represents the ongoing redevelopment of the original research project as a structured engineering portfolio project.

Version 2.0.0 introduces a modular Flutter application, interactive medication management, automated testing and continuous integration.

Embedded firmware reconstruction and hardware integration are the next major development milestones.

---

## 🔬 Research Background

| Information | Details |
|---|---|
| Research Program | TÜBİTAK 2209-A |
| Project Period | 2024/1 |
| Project Role | Project Lead |
| Academic Field | Electrical and Electronics Engineering |
| University | Karadeniz Technical University |
| Project Area | Medical Electronics and Embedded Systems |
| Academic Context | Graduation Project |
| Current Release | v2.0.0 |
| Development Status | Active Development |

The original research project included a multi-compartment medication dispenser, an ESP32-based control system and a Flutter mobile application.

The current redevelopment focuses on improving software architecture, maintainability, automated testing, embedded system simulation and system integration.

---

## 🎯 Project Objectives

- Support scheduled medication management.
- Reduce the risk of missed medication doses.
- Provide medication reminders.
- Develop an automated dispensing mechanism.
- Enable remote medication monitoring.
- Integrate mobile applications with embedded hardware.
- Implement modular and maintainable software.
- Improve system reliability through testing.
- Develop fault detection and recovery mechanisms.
- Apply professional software development practices.

---

## 📊 Current Project Status

| Module | Status |
|---|---|
| Flutter Mobile Application | Implemented |
| Modular Software Architecture | Implemented |
| User Dashboard | Implemented |
| Administrator Dashboard | Implemented |
| Medication CRUD Operations | Implemented |
| Shared State Management | Implemented |
| Medication Progress Tracking | Implemented |
| Unit and Widget Tests | Implemented |
| GitHub Actions CI | Implemented |
| Code Coverage Reporting | Implemented |
| Firebase Integration for V2 | Planned |
| Production Authentication | Planned |
| ESP32 Firmware Reconstruction | Planned |
| Embedded System Simulation | Planned |
| Hardware Integration | Planned |
| Clinical Safety Validation | Not Performed |

> Version 2.0.0 represents the mobile application development milestone, not a completed or clinically validated medical device.

---

## 🏗️ Target System Architecture

```mermaid
flowchart TD
    A[Administrator] --> C[Flutter Mobile Application]
    B[User] --> C

    C <--> D[Firebase Cloud Services]
    D <--> E[ESP32 Controller]

    E --> F[DRV8825 Motor Driver]
    F --> G[Medication Dispensing Mechanism]

    H[Medication Detection Sensor] --> E
    E --> I[OLED Display]
    E --> J[LED and Buzzer]

    classDef mobile fill:#7C3AED,color:#FFFFFF,stroke:#7C3AED
    classDef cloud fill:#2563EB,color:#FFFFFF,stroke:#2563EB
    classDef embedded fill:#0891B2,color:#FFFFFF,stroke:#0891B2
    classDef hardware fill:#0F766E,color:#FFFFFF,stroke:#0F766E

    class C mobile
    class D cloud
    class E embedded
    class F,G,H,I,J hardware
```

> This diagram represents the target integrated system architecture. Cloud services, reconstructed firmware and hardware communication are planned development components.

---

## 🧩 Mobile Software Architecture

The Flutter application follows a modular architecture that separates presentation, business logic, data models and reusable components.

```mermaid
flowchart TD
    A[Application Entry Point] --> B[Login Screen]

    B --> C[Admin Dashboard]
    B --> D[User Dashboard]

    C <--> E[Medication Service]
    D <--> E

    E --> F[Medication Model]
    D --> G[Medication Card]

    H[Application Theme] --> B
    H --> C
    H --> D

    classDef ui fill:#7C3AED,color:#FFFFFF,stroke:#7C3AED
    classDef logic fill:#2563EB,color:#FFFFFF,stroke:#2563EB
    classDef model fill:#0891B2,color:#FFFFFF,stroke:#0891B2

    class A,B,C,D,G,H ui
    class E logic
    class F model
```

### Presentation Layer

- Login screen
- Administrator dashboard
- User dashboard
- Reusable medication cards
- Centralized application theme

### Business Logic Layer

- Medication management service
- CRUD operations
- Shared application state
- ChangeNotifier-based updates
- Singleton design pattern

### Data Model Layer

- Medication data model
- Medication information management

### Architecture Benefits

- Separation of concerns
- Improved maintainability
- Reusable software components
- Improved testability
- Easier future hardware and cloud integration

---

## 📱 Current Application Features

### User Interface

- Material Design 3
- Redesigned login interface
- User and administrator dashboards
- Named route navigation
- Centralized application theme
- Reusable UI components

### Administrator Dashboard

- Create medication records
- View medication records
- Update medication information
- Delete medication records
- Manage medication data through an interactive interface

### User Dashboard

- Display medication information
- Interactive medication tracking
- Dynamic progress calculation
- Four-compartment medication box interface
- Shared state updates

### State Management

The application uses ChangeNotifier and the Singleton design pattern to share medication data between application screens.

The current implementation provides application-level medication management. Persistent cloud storage and production authentication are planned for subsequent releases.

---
## 📸 Application Screenshots

| Login Screen | Administrator Dashboard |
|:---:|:---:|
| <img src="docs/screenshots/login.png" width="350"> | <img src="docs/screenshots/admin-dashboard.png" width="350"> |

| User Dashboard | Medication Management |
|:---:|:---:|
| <img src="docs/screenshots/user-dashboard.png" width="350"> | <img src="docs/screenshots/medication-management.png" width="350"> |

> Screenshots from the v2.0.0 Flutter application prototype.

---
## ⚙️ Original Hardware Design

| Component | Function |
|---|---|
| ESP32 | Main embedded controller |
| NEMA 17 Stepper Motor | Medication dispensing mechanism |
| DRV8825 | Stepper motor control |
| JS40F Infrared Sensor | Medication detection |
| OLED Display | System information and status |
| LED | Visual notification |
| Buzzer | Audible notification |
| Multi-Compartment Enclosure | Medication storage |

The original mechanical design consisted of four medication compartments and a rotating dispensing mechanism.

The proposed dispensing mechanism uses a five-position gear structure with 72-degree angular intervals.

The original firmware and mechanical CAD files are not currently available in this repository.

The embedded system will be reconstructed and evaluated through simulation before physical hardware integration.

---

## 🔌 Embedded Software Development — Planned

The next development phase focuses on reconstructing the ESP32 firmware using modular embedded software engineering practices.

### Planned Firmware Modules

| Module | Responsibility |
|---|---|
| GPIO Driver | Digital input and output management |
| Motor Controller | Stepper motor position control |
| Sensor Manager | Medication detection |
| Display Manager | OLED status information |
| Notification Manager | LED and buzzer control |
| State Machine | System operating states |
| Communication Manager | Wi-Fi and data exchange |
| Scheduler | Medication timing management |
| Fault Manager | Error detection and recovery |
| Watchdog Manager | System responsiveness monitoring |

### Proposed Firmware Architecture

```mermaid
flowchart TD
    A[Application Layer] --> B[System State Machine]

    B --> C[Medication Scheduler]
    B --> D[Motor Controller]
    B --> E[Sensor Manager]
    B --> F[Notification Manager]
    B --> G[Communication Manager]
    B --> H[Fault Manager]

    D --> I[GPIO and Timer Drivers]
    E --> I
    F --> I

    F --> J[I2C Display Driver]
    G --> K[Wi-Fi Interface]

    I --> L[ESP32 Hardware]
    J --> L
    K --> L
```

### Proposed Operating States

```mermaid
stateDiagram-v2
    [*] --> Initialization

    Initialization --> Idle: Initialization successful
    Initialization --> Fault: Initialization failed

    Idle --> Dispensing: Scheduled dose request
    Dispensing --> WaitingForPickup: Dispensing completed

    WaitingForPickup --> Idle: Medication detected as collected
    WaitingForPickup --> Alert: Pickup timeout

    Alert --> Idle: Medication collected

    Dispensing --> Fault: Dispensing error
    Fault --> Initialization: Controlled recovery
```

### Planned Embedded Engineering Topics

- Embedded C/C++
- GPIO and peripheral configuration
- Hardware timers
- Interrupt handling
- Non-blocking programming
- State machine design
- I2C communication
- UART debugging
- Wi-Fi communication
- FreeRTOS tasks and synchronization
- Watchdog mechanisms
- Error handling
- Firmware testing

> The firmware architecture and operating states are proposed designs and have not yet been implemented or safety validated.

---

## 💻 Technologies and Engineering Tools

### Mobile Application

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform application development |
| Dart | Application programming |
| Material Design 3 | User interface design |
| ChangeNotifier | State management |
| Singleton | Shared service instance |

### Embedded Systems — Planned for V2

| Technology | Purpose |
|---|---|
| ESP32 | Embedded controller |
| C/C++ | Firmware development |
| FreeRTOS | Real-time task management |
| GPIO | Digital hardware control |
| I2C | Peripheral communication |
| UART | Debugging and communication |
| Wi-Fi | Network connectivity |
| Wokwi | Embedded system simulation |

### Cloud Services — Planned for V2

- Firebase Authentication
- Cloud Firestore
- Role-Based Access Control
- Medication scheduling
- Notification management
- Remote device communication

### Engineering and Development Tools

- Visual Studio Code
- Android Studio
- Git
- GitHub
- GitHub Actions
- Wokwi
- SolidWorks

---

## 📂 Repository Structure

```text
smart-medication-management-system/
│
├── .github/
│   └── workflows/
│       └── flutter-ci.yml
│
├── android/
├── ios/
├── linux/
├── macos/
├── web/
├── windows/
│
├── lib/
│   ├── core/
│   │   └── theme/
│   │       └── app_theme.dart
│   │
│   ├── models/
│   │   └── medication.dart
│   │
│   ├── screens/
│   │   ├── admin_screen.dart
│   │   ├── login_screen.dart
│   │   └── user_screen.dart
│   │
│   ├── services/
│   │   └── medication_service.dart
│   │
│   ├── widgets/
│   │   └── medication_card.dart
│   │
│   ├── anaekran.dart
│   └── main.dart
│
├── test/
│   ├── models/
│   │   └── medication_test.dart
│   │
│   ├── screens/
│   │   ├── admin_screen_test.dart
│   │   └── user_screen_test.dart
│   │
│   ├── services/
│   │   └── medication_service_test.dart
│   │
│   ├── widgets/
│   │   └── medication_card_test.dart
│   │
│   └── widget_test.dart
│
├── .gitignore
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

> This structure highlights the main application, testing and CI files.

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Git
- Visual Studio Code or Android Studio
- Google Chrome for web testing

### 1. Clone the Repository

```bash
git clone https://github.com/Symaablc/smart-medication-management-system.git
```

### 2. Navigate to the Project

```bash
cd smart-medication-management-system
```

### 3. Verify the Development Environment

```bash
flutter doctor
```

### 4. Install Dependencies

```bash
flutter pub get
```

### 5. Run Static Analysis

```bash
flutter analyze
```

### 6. Run Automated Tests

```bash
flutter test
```

### 7. Run the Application

```bash
flutter run -d chrome
```

---

## 🧪 Testing and Validation

The project includes automated software tests to improve application reliability and maintainability.

### Unit Tests

- Medication model validation
- Medication service operations
- CRUD functionality
- Shared state management
- Business logic validation

### Widget Tests

- Application startup
- Login and navigation flows
- Administrator dashboard
- User dashboard
- Medication card rendering
- User interface interactions
- Edge-case handling

### Test Commands

Run all automated tests:

```bash
flutter test
```

Run tests with coverage:

```bash
flutter test --coverage
```

Run static code analysis:

```bash
flutter analyze
```

The coverage report is generated locally in:

```text
coverage/lcov.info
```

Generated coverage reports are excluded from Git version control.

### Validation Status

| Validation Activity | Status |
|---|---|
| Dependency Installation | Passed |
| Flutter Static Analysis | Passed |
| Web Compilation | Previously Verified |
| Medication Model Tests | Implemented |
| Medication Service Tests | Implemented |
| Dashboard Widget Tests | Implemented |
| Application Navigation Tests | Implemented |
| Automated CI Workflow | Successfully Executed |
| Code Coverage Reporting | Implemented |
| Production Authentication Testing | Planned |
| Embedded System Simulation | Planned |
| Hardware Integration Testing | Planned |
| Clinical Safety Validation | Not Performed |

The latest automated workflow results are available in the GitHub Actions section.

[View GitHub Actions](https://github.com/Symaablc/smart-medication-management-system/actions)

---

## 🔄 Continuous Integration

The project uses GitHub Actions to automate software validation.

### CI Workflow

```mermaid
flowchart TD
    A[Git Push or Pull Request] --> B[Checkout Repository]
    B --> C[Setup Flutter]
    C --> D[Install Dependencies]
    D --> E[Static Code Analysis]
    E --> F[Run Automated Tests]
    F --> G[Calculate Code Coverage]
    G --> H[Upload Coverage Report]
    H --> I[Workflow Result]

    classDef pipeline fill:#2563EB,color:#FFFFFF,stroke:#2563EB
    classDef result fill:#0F766E,color:#FFFFFF,stroke:#0F766E

    class B,C,D,E,F,G,H pipeline
    class I result
```

### CI Responsibilities

- Prepare an independent development environment.
- Install project dependencies.
- Perform static code analysis.
- Execute automated software tests.
- Calculate test coverage.
- Upload generated coverage reports.
- Detect software regressions.

Workflow configuration:

```text
.github/workflows/flutter-ci.yml
```

[![Flutter CI](https://github.com/Symaablc/smart-medication-management-system/actions/workflows/flutter-ci.yml/badge.svg?branch=main)](https://github.com/Symaablc/smart-medication-management-system/actions/workflows/flutter-ci.yml)

---

## 📦 Release Management

### Version 2.0.0

**Release Date:** December 30, 2026

Version 2.0.0 represents a major mobile application development milestone.

### Release Highlights

- Modular Flutter application architecture
- Redesigned login and dashboard interfaces
- Medication CRUD operations
- Shared state management
- Dynamic medication tracking
- Four-compartment medication box interface
- Automated unit and widget tests
- GitHub Actions CI pipeline
- Code coverage reporting
- Improved technical documentation

[View v2.0.0 Release](https://github.com/Symaablc/smart-medication-management-system/releases/tag/v2.0.0)

The release contains the mobile application source code. Reconstructed firmware and integrated hardware are planned for future releases.

---

## 🌿 Git Branch Strategy

| Branch | Purpose |
|---|---|
| main | Stable development milestones and releases |
| development-v2 | Version 2 development history |
| docs/* | Documentation improvements |
| feature/* | New application features |
| firmware/* | Embedded software development |
| fix/* | Bug fixes |

Future development will follow a branch-based workflow.

```mermaid
flowchart LR
    A[Create Branch] --> B[Develop Feature]
    B --> C[Run Local Tests]
    C --> D[Commit Changes]
    D --> E[Push Branch]
    E --> F[Pull Request]
    F --> G[CI Validation]
    G --> H[Merge into Main]
    H --> I[Release]
```

### Commit Message Conventions

| Prefix | Purpose |
|---|---|
| feat | New functionality |
| fix | Bug fixes |
| refactor | Code restructuring |
| test | Test implementation |
| docs | Documentation changes |
| ci | Continuous integration changes |
| chore | Repository maintenance |

---

## 📈 Development Roadmap

### Phase 1 — Mobile Application

- [x] Configure development environment
- [x] Restore Flutter application
- [x] Improve navigation architecture
- [x] Implement modular software architecture
- [x] Develop login interface
- [x] Develop administrator dashboard
- [x] Develop user dashboard
- [x] Implement medication data model
- [x] Implement medication CRUD operations
- [x] Implement shared state management
- [x] Implement medication progress tracking
- [x] Develop reusable UI components

### Phase 2 — Software Quality and DevOps

- [x] Resolve static analysis issues
- [x] Implement unit tests
- [x] Implement widget tests
- [x] Implement application navigation tests
- [x] Configure GitHub Actions
- [x] Configure automated coverage reporting
- [x] Complete Pull Request workflow
- [x] Merge Version 2 into main
- [x] Organize generated repository files
- [x] Publish v2.0.0 release
- [x] Complete application screenshot documentation

### Phase 3 — Embedded Software

- [ ] Configure ESP32 development environment
- [ ] Create embedded firmware directory
- [ ] Configure Wokwi simulation
- [ ] Implement modular C/C++ architecture
- [ ] Implement GPIO control
- [ ] Implement stepper motor control
- [ ] Implement medication detection
- [ ] Implement OLED display control
- [ ] Implement LED and buzzer control
- [ ] Implement system state machine
- [ ] Implement non-blocking scheduling
- [ ] Implement UART debugging
- [ ] Evaluate FreeRTOS integration
- [ ] Implement fault detection
- [ ] Implement watchdog mechanisms
- [ ] Develop firmware tests

### Phase 4 — Cloud and System Integration

- [ ] Implement Firebase Authentication
- [ ] Implement Cloud Firestore
- [ ] Implement role-based access control
- [ ] Implement medication scheduling
- [ ] Implement notification management
- [ ] Implement ESP32 Wi-Fi communication
- [ ] Implement mobile-to-device communication
- [ ] Implement remote medication monitoring
- [ ] Validate communication failure scenarios
- [ ] Perform hardware integration tests

### Phase 5 — System Validation

- [ ] Validate dispensing accuracy
- [ ] Evaluate medication detection reliability
- [ ] Evaluate timing accuracy
- [ ] Test power interruption scenarios
- [ ] Test network interruption scenarios
- [ ] Evaluate fault recovery
- [ ] Complete system integration testing
- [ ] Complete technical documentation

---

## 🎓 Engineering Competencies

### Demonstrated Through Current Development

- Mobile Application Development
- Modular Software Architecture
- Object-Oriented Programming
- Software Design Patterns
- State Management
- Unit Testing
- Widget Testing
- Static Code Analysis
- Continuous Integration
- Git and GitHub
- Branch Management
- Pull Request Workflow
- Release Management
- Technical Documentation

### Original Research Experience and Future Development

- Embedded Software Development
- Electronic System Design
- Medical Electronics
- Microcontroller Programming
- Hardware and Software Integration
- Motor Control
- Sensor Integration
- IoT System Architecture
- System Testing and Validation
- Research and Development

---

## ⚠️ Disclaimer

This project is an academic research and engineering prototype.

It is not a certified medical device and is not intended for clinical use.

The current software release has not been validated for real-world medication dispensing.

Clinical deployment would require appropriate safety engineering, risk management, hardware validation, regulatory approval and professional supervision.

---

## 👩‍💻 Developer

<div align="center">

### Şeyma Balcı

**Electrical & Electronics Engineer**

Embedded Systems | Medical Electronics | Software Development | R&D

[![GitHub](https://img.shields.io/badge/GitHub-Symaablc-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Symaablc)

[![LinkedIn](https://img.shields.io/badge/LinkedIn-%C5%9Eeyma%20Balc%C4%B1-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/seyma-balci-/)

---

*Combining engineering, technology and healthcare to develop intelligent systems.*

</div>