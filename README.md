
<div align="center">

# 💊 Smart Medication Management System

### Embedded Systems • Medical Electronics • Mobile Application

![Status](https://img.shields.io/badge/Status-In%20Development-8B5CF6?style=for-the-badge)
![Research](https://img.shields.io/badge/Research-TÜBİTAK%202209--A-0891B2?style=for-the-badge)
![Version](https://img.shields.io/badge/Version-2.0-EC4899?style=for-the-badge)

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![ESP32](https://img.shields.io/badge/ESP32-E7352C?style=for-the-badge&logo=espressif&logoColor=white)
![C++](https://img.shields.io/badge/C%2B%2B-00599C?style=for-the-badge&logo=cplusplus&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)

**An interdisciplinary engineering project combining embedded systems, medical electronics, IoT and mobile application development.**

</div>

---

## 📖 Project Overview

The Smart Medication Management System is designed to support medication adherence through scheduled reminders, automated medication dispensing and remote monitoring.

The system primarily targets elderly individuals and patients who require assistance with regular medication management.

The project combines electronic hardware, embedded software, mechanical design and mobile application development within an integrated system architecture.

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

This repository represents the ongoing redevelopment of the original research project as an engineering portfolio project.

The original project included a multi-compartment medication dispenser, an ESP32-based control system and a Flutter mobile application.

Version 2 focuses on rebuilding and improving the software architecture, documentation, embedded system simulation and system integration.

---

## 🎯 Project Objectives

- Support scheduled medication management.
- Reduce the risk of missed medication doses.
- Provide medication reminders.
- Develop an automated dispensing mechanism.
- Enable remote medication monitoring.
- Integrate mobile software with embedded hardware.
- Improve system reliability through testing and validation.

---

## 🏗️ Target System Architecture

```mermaid
flowchart TD
    A[Administrator] --> C[Flutter Mobile Application]
    B[User] --> C
    C <--> D[Firebase Cloud Services]
    D <--> E[ESP32 Controller]

    E --> F[Stepper Motor Driver]
    F --> G[Medication Dispensing Mechanism]

    E --> H[Medication Detection Sensor]
    E --> I[OLED Display]
    E --> J[LED and Buzzer]

    H --> E

    classDef mobile fill:#7C3AED,color:#FFFFFF,stroke:#7C3AED
    classDef cloud fill:#2563EB,color:#FFFFFF,stroke:#2563EB
    classDef embedded fill:#0891B2,color:#FFFFFF,stroke:#0891B2
    classDef hardware fill:#0F766E,color:#FFFFFF,stroke:#0F766E

    class C mobile
    class D cloud
    class E embedded
    class F,G,H,I,J hardware
```

> This diagram represents the target integrated system architecture. Some components are currently being redeveloped and are not yet implemented in this repository.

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

The original firmware and mechanical CAD files are not currently available in this repository. The embedded system will be reconstructed and evaluated using simulation.

---

## 💻 Software Technologies

### Mobile Application

- Flutter
- Dart
- Material Design 3
- Named Route Navigation
- User and Administrator Interfaces

### Embedded Systems — Planned

- ESP32
- C/C++
- GPIO Control
- Stepper Motor Control
- Sensor Integration
- I2C Communication
- Wi-Fi Communication
- State Machine Architecture

### Cloud Services — Planned for V2

- Firebase Authentication
- Cloud Firestore
- Role-Based Access Control
- Medication Scheduling
- Notification Management

### Engineering Tools

- Visual Studio Code
- Git and GitHub
- Android Studio
- Wokwi
- SolidWorks

---

## 📱 Current Application Features

- Material 3 user interface
- User and administrator entry screens
- Independent screen navigation
- User dashboard placeholder
- Administrator dashboard placeholder
- Return-to-login navigation
- Cross-platform Flutter project structure

The current version provides basic navigation and interface functionality. Production authentication and medication management are not yet implemented.

---

## 📂 Repository Structure

```text
smart-medication-management-system/
│
├── android/
├── ios/
├── lib/
│   ├── main.dart
│   ├── anaekran.dart
│   └── mobiluyg
├── linux/
├── macos/
├── test/
├── web/
├── windows/
├── pubspec.yaml
├── analysis_options.yaml
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Git
- Visual Studio Code or Android Studio
- Google Chrome for web testing

### Clone the Repository

```bash
git clone https://github.com/Symaablc/smart-medication-management-system.git
```

### Navigate to the Project

```bash
cd smart-medication-management-system
```

### Install Dependencies

```bash
flutter pub get
```

### Run Static Analysis

```bash
flutter analyze
```

### Run the Application

```bash
flutter run -d chrome
```

---

## 🧪 Development and Validation

| Test | Current Result |
|---|---|
| Dependency Installation | Passed |
| Flutter Static Analysis | Passed |
| Web Compilation | Passed |
| Login Screen Rendering | Passed |
| Navigation Testing | Pending Verification |
| Authentication Testing | Planned |
| Embedded System Simulation | Planned |
| Hardware Integration Testing | Planned |

Development environment:

- Flutter 3.32.1
- Dart 3.8.1
- Windows 11
- Google Chrome
- Visual Studio Code

Latest verified static analysis result:

```text
No issues found!
```

---

## 📈 Development Roadmap

- [x] Configure development environment
- [x] Clone and organize repository
- [x] Create development branch
- [x] Restore Flutter application
- [x] Refactor existing source code
- [x] Improve navigation architecture
- [x] Resolve static analysis issues
- [x] Validate web compilation
- [ ] Complete functional navigation testing
- [ ] Create modular Flutter architecture
- [ ] Develop modern application dashboard
- [ ] Implement Firebase Authentication
- [ ] Implement Cloud Firestore
- [ ] Develop medication scheduling
- [ ] Implement notification management
- [ ] Reconstruct ESP32 firmware
- [ ] Develop embedded system simulation
- [ ] Implement mobile-to-device communication
- [ ] Perform integration testing
- [ ] Complete technical documentation

---

## 🌿 Branch Strategy

| Branch | Purpose |
|---|---|
| main | Original project and stable releases |
| development-v2 | Active development and improvements |

Development changes are implemented in a separate branch before integration into the main branch.

---

## 🎓 Engineering Competencies

- Embedded Software Development
- Electronic System Design
- Hardware and Software Integration
- Medical Electronics
- Mobile Application Development
- IoT System Architecture
- Technical Testing and Validation
- Version Control
- Research and Development
- Technical Documentation

---

## ⚠️ Disclaimer

This project is an academic research and engineering prototype.

It is not a certified medical device and must not be used for clinical medication dispensing without appropriate safety validation, regulatory approval and professional supervision.

---

## 👩‍💻 Developer

<div align="center">

### Şeyma Balcı

**Electrical & Electronics Engineering**

Embedded Systems | Medical Electronics | Software Development | R&D

[![GitHub](https://img.shields.io/badge/GitHub-Symaablc-181717?style=for-the-badge&logo=github)](https://github.com/Symaablc)

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Şeyma%20Balcı-0077B5?style=for-the-badge&logo=linkedin)](https://www.linkedin.com/in/seyma-balci-/)

---

*Combining engineering, technology and healthcare to develop intelligent systems.*

</div>
