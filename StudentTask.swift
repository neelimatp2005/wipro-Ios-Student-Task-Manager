import Foundation

/// One task in the list.
/// It is called StudentTask because Swift already has a type named Task.
struct StudentTask: Identifiable, Codable {
    var id = UUID()
    var title: String
    var notes: String = ""
    var dueDate: Date?              // nil means "no due date"
    var isCompleted: Bool = false

    /// True when the due day has passed and the task is still pending.
    var isOverdue: Bool {
        guard let dueDate, !isCompleted else { return false }
        return dueDate < Calendar.current.startOfDay(for: Date())
    }
}
