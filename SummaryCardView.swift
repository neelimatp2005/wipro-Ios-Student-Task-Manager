import SwiftUI

/// The coloured progress card at the top of the screen.
struct SummaryCardView: View {
    let completed: Int
    let total: Int

    // Avoid dividing by zero when there are no tasks.
    private var progress: Double {
        total == 0 ? 0 : Double(completed) / Double(total)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Your progress")
                .font(.headline)

            Text("\(completed) of \(total) tasks completed")
                .font(.title2.bold())

            ProgressView(value: progress)
                .tint(.white)

            Text("\(total - completed) still pending")
                .font(.subheadline)
        }
        .foregroundStyle(.white)
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(colors: [.indigo, .purple],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing),
            in: RoundedRectangle(cornerRadius: 20)
        )
    }
}

#Preview {
    SummaryCardView(completed: 2, total: 5)
        .padding()
}
