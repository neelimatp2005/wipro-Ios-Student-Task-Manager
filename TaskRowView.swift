import SwiftUI

/// One row in the task list.
struct TaskRowView: View {
    let task: StudentTask
    let onToggle: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            Button(action: onToggle) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(task.isCompleted ? Color.green : Color.indigo)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(task.isCompleted ? "Mark as pending" : "Mark as completed")

            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .font(.headline)
                    .strikethrough(task.isCompleted)
                    .foregroundStyle(task.isCompleted ? Color.secondary : Color.primary)

                if !task.notes.isEmpty {
                    Text(task.notes)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }

                if let dueDate = task.dueDate {
                    Label(dueDate.formatted(date: .abbreviated, time: .omitted),
                          systemImage: "calendar")
                        .font(.caption)
                        .foregroundStyle(task.isOverdue ? Color.red : Color.secondary)
                }
            }
        }
        .padding(.vertical, 6)
    }
}

#Preview {
    List {
        TaskRowView(task: StudentTask(title: "Finish lab report",
                                      notes: "Add the circuit diagram",
                                      dueDate: Date())) {}
    }
}
