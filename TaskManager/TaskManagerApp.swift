//
//  TaskManagerApp.swift
//  TaskManager
//
//  Created by Zartab Khalil on 15/06/2026.
//

import SwiftUI
import SwiftData
@main
struct TaskManagerApp: App {
    var body: some Scene {
        WindowGroup {
            TaskViewContainer()
        }
        .modelContainer(for:TaskModel.self)
    }
}
