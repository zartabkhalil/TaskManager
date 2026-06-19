//
//  TaskViewContainer.swift
//  TaskManager
//
//  Created by Zartab Khalil on 16/06/2026.
//

import SwiftUI
import SwiftData
struct TaskViewContainer: View {
    @Environment(\.modelContext) private var modelContext

        var body: some View {
            TaskListView(
                taskViewModel: TaskListViewModel(modelContext: modelContext)
            )
        }
}

#Preview {
    TaskViewContainer()
            .modelContainer(for: TaskModel.self, inMemory: true)
}
