//
//  TaskModel.swift
//  TaskManager
//
//  Created by Zartab Khalil on 15/06/2026.
//



import SwiftUI
import Foundation
import SwiftData

enum Priority:String,CaseIterable,Codable {
    case low,medium,high
    
    
    
    var title:String {
        switch self{
        case .low:
            return "Low"
        case .medium:
            return "Medium"
        case .high:
            return "High"
        }
    }
    var color:Color {
        switch self{
        case .low:
            return Color.yellow
        case .medium:
            return Color.orange
        case .high:
            return Color.red
        }
    }
}


@Model
class TaskModel:Identifiable{
    var id:UUID
    var title:String
    var isCompleted:Bool
    var priority:Priority
    var dueDate:Date?
    
    init(
        id:UUID = UUID(),
        title:String,
        isCompleted:Bool = false,
        priority:Priority = .medium,
        dueDate:Date? = nil
    ){
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.priority = priority
        self.dueDate = dueDate
    }
}
