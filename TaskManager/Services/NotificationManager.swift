//
//  NotificationManager.swift
//  TaskManager
//
//  Created by Zartab Khalil on 18/06/2026.
//
import UserNotifications

class NotificationManager {
    static let shared = NotificationManager()
    
    private init(){}
    
    func requestPermission(){
        UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert,.sound,.badge]
        ){ granted,error in
            
            if granted {
                print("Permission Grangted \(granted)")
            }else{
                print("Permission Denied \(String(describing: error))")
            }
            
            
        }
    }
    
    //schedule Notfication
    func scheduleNotification(for task:TaskModel){
        
        
        //guard to have to dueDate
        guard let dueDate  = task.dueDate else{
            return
        }
        
        let content = UNMutableNotificationContent()
        content.title = "Task Remainder"
        content.body  = task.title
        content.sound = .default
        
       
        // trigger
        let components = Calendar.current.dateComponents(
            [.year,.month,.day,.hour,.minute],
            from: dueDate
        )
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
        
        let request = UNNotificationRequest(
            identifier: task.id.uuidString, content: content, trigger: trigger
        )
        
        
        UNUserNotificationCenter.current().add(request){ error in
            if let error {
                print("Notification Error:", error)
            } else {
                print("Notification Scheduled")
            }
        }
    }
    
    func cancelNotification(for task:TaskModel){
        UNUserNotificationCenter
            .current()
            .removePendingNotificationRequests(
                withIdentifiers: [task.id.uuidString]
            )
    }
}
