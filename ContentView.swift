import SwiftUI

/// The two lists the user can switch between.
enum TaskFilter: String, CaseIterable, Identifiable {
    case pending = "Pending"
    case completed = "Completed"

    var id: Self { self }
}

/// The main screen.
struct ContentView: View {
    @Environment(TaskStore.self) private var store

    @State private var filter: TaskFilter = .pending
    @State private var isShowingAddTask = false

    private var visibleTasks: [StudentTask] {
        filter == .pending ? store.pendingTasks : store.completedTasks
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    SummaryCardView(completed: store.completedTasks.count,
                                    total: store.tasks.count)
                        .listRowInsets(EdgeInsets())
                        .listRowBackground(Color.clear)
                }

                Section {
                    Picker("Show", selection: $filter) {
                        ForEach(TaskFilter.allCases) { option in
                            Text(option.rawValue).tag(option)
                        }
                    }
                    .pickerStyle(.segmented)
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
                }

                Section {
                    if visibleTasks.isEmpty {
                        emptyMessage
                    } else {
                        ForEach(visibleTasks) { task in
                            TaskRowView(task: task) {
                                withAnimation { store.toggleCompletion(of: task) }
                            }
                            .swipeActions(edge: .trailing) {
                                Button("Delete", systemImage: "trash", role: .destructive) {
                                    withAnimation { store.delete(task) }
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("My Tasks")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button("Add Task", systemImage: "plus") {
                        isShowingAddTask = true
                    }
                }
            }
            .sheet(isPresented: $isShowingAddTask) {
                AddTaskView()
            }
        }
    }

    private var emptyMessage: some View {
        ContentUnavailableView(
            filter == .pending ? "No pending tasks" : "No completed tasks",
            systemImage: filter == .pending ? "checklist" : "checkmark.seal",
            description: Text(filter == .pending
                              ? "Tap + to add a task."
                              : "Tasks you finish will appear here.")
        )
    }
}

#Preview {
    // A temporary file keeps preview data separate from real data.
    ContentView()
        .environment(TaskStore(fileURL: URL.temporaryDirectory.appending(path: "preview.json")))
}
