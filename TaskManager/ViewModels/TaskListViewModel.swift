//
//  TaskListViewModel.swift
//  TaskManager
//
//  Created by Zartab Khalil on 15/06/2026.
//

//
//  TaskListViewModel.swift
//  TaskManager
//
//  Created by Zartab Khalil on 15/06/2026.
//

import SwiftUI
import Foundation
internal import Combine
import SwiftData

@MainActor
class TaskListViewModel:ObservableObject {
    
    private let modelContext: ModelContext
   
    
    init(modelContext:ModelContext){
        self.modelContext = modelContext
    }
    
   
     func addTask(title:String, priority:Priority = .medium, dueDate:Date? = nil){
        let  task = TaskModel(title:title,isCompleted:false,priority:priority, dueDate:dueDate )
         modelContext.insert(task)
         do {
             try modelContext.save()
         }catch{
             print(error)
         }
         
         NotificationManager.shared.scheduleNotification(for: task)

         
    }
    
     func toggleCompletion(for task:TaskModel){
         task.isCompleted.toggle()
         do {
             try modelContext.save()
         }catch{
             print(error)
         }
         
         NotificationManager.shared.cancelNotification(for: task)
        
    }
    
    func deleteTask(for task:TaskModel){
         modelContext.delete(task)
        do {
            try modelContext.save()
        }catch{
            print(error)
        }
        
        //cancle Notificaton
        if task.isCompleted {
                NotificationManager.shared.cancelNotification(for: task)
            } else {
                NotificationManager.shared.scheduleNotification(for: task)
            }
    }
}
