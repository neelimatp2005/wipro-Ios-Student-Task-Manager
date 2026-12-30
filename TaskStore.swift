import Foundation
import Observation

/// Holds all tasks and saves them to a JSON file on the device.
/// Views update automatically when `tasks` changes.
@Observable
class TaskStore {
    private(set) var tasks: [StudentTask] = []

    private let fileURL: URL

    init(fileURL: URL = URL.documentsDirectory.appending(path: "tasks.json")) {
        self.fileURL = fileURL
        load()
    }

    // MARK: - Lists used by the screen

    /// Unfinished tasks, earliest due date first. Tasks without a date go last.
    var pendingTasks: [StudentTask] {
        tasks
            .filter { !$0.isCompleted }
            .sorted { ($0.dueDate ?? .distantFuture) < ($1.dueDate ?? .distantFuture) }
    }

    var completedTasks: [StudentTask] {
        tasks.filter { $0.isCompleted }
    }

    // MARK: - Actions

    func add(_ task: StudentTask) {
        tasks.append(task)
        save()
    }

    func delete(_ task: StudentTask) {
        tasks.removeAll { $0.id == task.id }
        save()
    }

    func toggleCompletion(of task: StudentTask) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[index].isCompleted.toggle()
        save()
    }

    // MARK: - Saving and loading

    private func save() {
        do {
            let data = try JSONEncoder().encode(tasks)
            try data.write(to: fileURL, options: .atomic)
        } catch {
            print("Could not save tasks: \(error)")
        }
    }

    private func load() {
        // On the first launch there is no file yet, so there is nothing to load.
        guard FileManager.default.fileExists(atPath: fileURL.path(percentEncoded: false)) else { return }

        do {
            let data = try Data(contentsOf: fileURL)
            tasks = try JSONDecoder().decode([StudentTask].self, from: data)
        } catch {
            print("Could not load tasks: \(error)")
            // Keep a copy of the unreadable file so the next save does not destroy it.
            let backupURL = fileURL.appendingPathExtension("backup")
            try? FileManager.default.removeItem(at: backupURL)
            try? FileManager.default.copyItem(at: fileURL, to: backupURL)
        }
    }
}
