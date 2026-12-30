# Project Guide

## 1. Project structure

```
StudentTaskManager/                     (top folder)
├── StudentTaskManager.xcodeproj/
│   └── project.pbxproj
├── StudentTaskManager/                 (app source)
│   ├── StudentTaskManagerApp.swift
│   ├── Models/
│   │   └── StudentTask.swift
│   ├── Store/
│   │   └── TaskStore.swift
│   ├── Views/
│   │   ├── ContentView.swift
│   │   ├── SummaryCardView.swift
│   │   ├── TaskRowView.swift
│   │   └── AddTaskView.swift
│   └── Assets.xcassets/
├── screenshots/
├── README.md
├── GUIDE.md
└── .gitignore
```

## 2. Purpose of each file

| File | Purpose |
|---|---|
| `StudentTaskManagerApp.swift` | Entry point. Creates the store and shows the first screen. |
| `StudentTask.swift` | The data model: what one task contains. |
| `TaskStore.swift` | Adds, deletes, completes, saves and loads tasks. |
| `ContentView.swift` | Main screen with the Pending/Completed switch and list. |
| `SummaryCardView.swift` | Progress card. |
| `TaskRowView.swift` | Design of one task row. |
| `AddTaskView.swift` | Form for a new task. |
| `Assets.xcassets` | App icon and accent colour. |
| `project.pbxproj` | Xcode's project settings. You do not edit this by hand. |
| `screenshots/` | Images for the README. |
| `README.md` | GitHub front page. |
| `.gitignore` | Stops temporary files being uploaded to GitHub. |

## 3. Run it in Xcode

You need a Mac with Xcode 16 or later. Xcode does not run on Windows.

1. Install Xcode from the Mac App Store and open it once. Let it install the iOS components.
2. Unzip `StudentTaskManager.zip`.
3. Double-click `StudentTaskManager.xcodeproj`. Click **Trust** if asked.
4. In the bar at the top of Xcode, choose an iPhone simulator. If none is listed, add the iOS platform under Settings > Components.
5. Press `Cmd + R`. The first build may take a few minutes.

### To run on your own iPhone (optional)

1. Connect the iPhone and trust the computer.
2. Select the project, then the target, then **Signing & Capabilities**.
3. Choose your Apple ID as the **Team**.
4. Change the bundle identifier to something unique, such as `com.yourname.StudentTaskManager`.
5. Turn on Developer Mode on the iPhone (Settings > Privacy & Security), then press `Cmd + R`.

## 4. Test before submitting

| Step | Expected result |
|---|---|
| Open the app for the first time | "No pending tasks" message |
| Tap + and leave the title empty | Save is disabled |
| Add a task with a due date | It appears under Pending |
| Tap its circle | It moves to Completed and progress updates |
| Tap the circle again | It returns to Pending |
| Swipe left and tap Delete | It is removed |
| Add a task, press `Cmd + .` in Xcode, then run again | The task is still there |

## 5. Screenshots and GitHub

1. In the Simulator, press `Cmd + S` to save a screenshot (usually to the Desktop).
2. Rename them `pending.png`, `add-task.png` and `completed.png` and move them into `screenshots`.
3. Put your name and college in the README.
4. Create an empty repository on GitHub, then run this in Terminal inside the project folder:

```
git init
git add .
git commit -m "Student Task Manager"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/StudentTaskManager.git
git push -u origin main
```

## 6. Viva questions

**Why SwiftUI?** You describe what the screen should show, and it updates when the data changes.

**What does `@Observable` do?** It lets views notice changes in `TaskStore` and redraw.

**What is `@State`?** Data that a view (or the app) owns and keeps between redraws.

**How is the store shared?** It is placed in the environment and read with `@Environment`.

**What is `Codable`?** It lets Swift convert tasks to JSON and back.

**Where are tasks saved?** In `tasks.json` inside the app's Documents folder. Deleting the app deletes them.
