# Project 1: Task Management (To-Do List) Mobile App (SQLite)

A professional task management mobile application built with Flutter and Dart, utilizing the GetX Pattern architecture and local SQLite storage for state management and data persistence.

## Key Features Developed
* **CRUD Operations**: Complete task lifecycle management (create, read, update, delete, toggle completion states).
* **SQLite Database Storage**: Local data storage and persistent data management via a raw SQLite database helper layer.
* **GetX State Management**: Reactive controller bindings mapping input controls, database records, and screen states in real-time.
* **Interactive UI/UX**: Custom onboarding, dynamic home dashboards (with progress percentage rings and priority filter groups), and calendar date selectors.
* **Tested & Bug-Free**: Conforms to standard Dart static analysis rules with zero linting warnings.

---

## High-Fidelity UI Screens Ported

### 1. Welcome Onboarding Screen
* Sleek welcome UI with horizontal list slider items describing app capabilities.
* Animated and interactive "Let's Start" navigation trigger.

### 2. Home Dashboard Screen
* Dynamic circular progress ring displaying real-time daily task completion percentage.
* Horizontal scrollable view containing active "In Progress" tasks.
* Grouped categories mapping tasks to priority levels.

### 3. Today's Tasks Screen
* Scrollable 5-day calendar date picker selector (calculates date values surrounding today).
* Status filter tabs ("All", "To do", "In Progress", "Completed") for real-time task views.
* Interactive checkboxes for instant completion toggles.

### 4. Add/Edit Task Screen
* Input project cards using borderless form inputs.
* Dropdown bottom-sheet list for selecting priority levels.
* Date picker calendar dialog interface.
* Danger zone delete block in edit mode.

---

## Technical Architecture

```mermaid
graph TD
  UI[Views / Screens] -->|GetX Reactive Binding| Controller[GetX Controllers]
  Controller -->|Request CRUD Actions| DB[DatabaseHelper SQLite]
  DB -->|Read/Write Raw Records| SQLite[(SQLite Storage)]
  SQLite -->|Expose Models| Controller
  Controller -->|Notify UI Updates| UI
```

* **Framework**: Flutter SDK (Dart)
* **Design Pattern**: GetX Pattern (Views, Controllers, Bindings, Routes, Providers)
* **Local Database**: `sqflite` (relational SQL data layout)
* **Routing**: GetX Named Route Navigator
