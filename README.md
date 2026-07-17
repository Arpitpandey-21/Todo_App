# Simple To-Do Flutter App 🚀

A clean, minimal, and stateful To-Do application built with Flutter. This project was developed as part of my learning journey to master Flutter, cross-platform mobile development, and state management logic.

## 📱 App Preview
- **Home Screen:** Displays a structured list of your daily tasks inside clean Material Cards. Shows an empty state message when no tasks are available.
- **Add Task Screen:** A dedicated screen with a stylized input field (TextField) and a save button to create new tasks seamlessly.

## 🛠️ Features Implemented
- **Dynamic List Views:** Utilizes `ListView.builder` for rendering items efficiently.
- **Bi-directional Navigation:** Implemented robust routing using `Navigator.push` and `Navigator.pop`.
- **Data Transfer Between Screens:** Learned how to pass typed data from a child screen back to the parent screen using asynchronous `.then()` futures.
- **Stateful Architecture:** Upgraded from `Stateless` to `StatefulWidget` to use `setState()` for real-time UI refreshing.

## 🧠 What I Learned From This Project

Building this app helped me clear foundational concepts that are crucial for high-growth startups and complex software engineering:

1. **Widget Tree & Context Hierarchy:** - Understood the absolute importance of `BuildContext`. 
   - Resolved the famous *"Navigator operation requested with a context that does not include a Navigator"* exception by properly restructuring `MaterialApp` inside `main.dart` and keeping `app.dart` independent.

2. **State Management Basics:**
   - Learned the difference between `StatelessWidget` (static UI) and `StatefulWidget` (dynamic/reactive UI).
   - Mastered `setState()` to update the local `List<String>` array and instantly refresh the UI upon adding a new task.

3. **User Input Handling:**
   - Worked with `TextEditingController` to capture user input text securely.
   - Practiced resource optimization by overriding the `dispose()` method to memory-manage controllers.

4. **UI Styling & Layouts:**
   - Designed clean layouts using `Scaffold`, `AppBar`, `Padding`, `Column`, `Card`, and `ListTile`.
   - Used `CircleAvatar` to dynamically auto-number the tasks based on their index.

## 🚀 How to Run Locally

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/arpitpandey-21/todo_app.git](https://github.com/arpitpandey-21/todo_app.git)
