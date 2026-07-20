# Flutter Task Manager App 📝

A clean, responsive, and functional To-Do application built with Flutter. This project was developed to gain hands-on experience with cross-platform mobile app development, screen navigation, and reactive state management in Dart.

---

## 🚀 Overview

The application provides a seamless flow for managing daily tasks:
- **Home Dashboard (`app.dart`):** Displays an overview of current tasks in styled Material Cards. If no tasks are present, a friendly empty-state prompt encourages the user to add one.
- **Task Input Screen (`add_task_screen.dart`):** Features a clean input form with an outlined `TextField` and action button to handle new task creation.

---

## 🛠️ Architecture & Features

- **Reactive State Management:** Upgraded to a `StatefulWidget` architecture to utilize `setState()`, enabling dynamic list updates whenever a new task is created.
- **Screen Navigation & Data Passing:** Uses `Navigator.push` and `Navigator.pop` to handle bi-directional navigation, utilizing Dart's asynchronous `.then()` future to receive task data back on the main screen.
- **Resource Management:** Implemented explicit lifecycle handling using `dispose()` on `TextEditingController` instances to prevent memory leaks.
- **Dynamic Layouts:** Built using Flutter core widgets such as `Scaffold`, `AppBar`, `ListView.builder`, `Card`, and `ListTile` with dynamic index numbering using `CircleAvatar`.

---

## 🧠 Key Technical Learnings

Building this project reinforced fundamental concepts critical for scaling Flutter applications:

1. **Context & Navigator Hierarchy:** Resolved widget tree context scoping issues by decoupling `MaterialApp` in `main.dart` from the primary screen view in `app.dart`.
2. **Stateful vs. Stateless Widgets:** Mastered when to hold local state versus rendering static UI elements.
3. **Controller Optimization:** Gained practical experience capturing user input through controllers while properly managing their memory lifecycle.

---

## 💻 Tech Stack

- **Framework:** Flutter (Dart)
- **UI Architecture:** Material Design
- **IDE:** Visual Studio Code

---

*Built with a focus on writing clean, maintainable Dart code and mastering mobile architecture.*
