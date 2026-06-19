//
//  TaskRowView.swift
//  TaskManager
//
//  Created by Zartab Khalil on 15/06/2026.
//

import SwiftUI

struct TaskRowView: View {
    var task:TaskModel
    var body: some View {
        VStack{
            HStack{
                Text(task.title)
                    .font(.system(size: 20,weight: .bold))
                    
                Spacer()
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(task.isCompleted ? .green : .gray)
                    .font(.system(size: 22))
            }
            HStack{
                Text(task.priority.title)
                    .font(.system(size: 14))
                    .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(task.priority.color)
                        .foregroundStyle(.white)
                        .clipShape(Capsule())
                Spacer()
                if let date = task.dueDate {
                    Text(getDate(date: date))
                        .font(.callout)
                }
                
                
            }
            .frame(maxWidth:.infinity,alignment: .leading)
            
        }
        .padding()
        .frame(maxWidth:.infinity,alignment: .leading)
        .background(Color(.white))
        .cornerRadius(12)
        
    
    }
    
    func getDate(date:Date)->String{
        let calendar = Calendar.current
        let now = Date()
        //formate for time
        
        let timeFormatter:DateFormatter = {
            let f = DateFormatter()
            f.dateFormat = "h:mm a"
            return f
        }()
        
        let dayTimeFormatter:DateFormatter = {
            let f = DateFormatter()
            f.dateFormat = "EEE h:mm a"
            return f
        }()
        
        
        // Formatter for full date (17 Jun 17:00)
            let fullFormatter: DateFormatter = {
                let f = DateFormatter()
                f.dateFormat = "d MMM h:mm a"
                return f
            }()
        
        if calendar.isDateInToday(date){
            return  "\(timeFormatter.string(from: date))"
        }
        
        // 2. Tomorrow
            if calendar.isDateInTomorrow(date) {
                return "Tomorrow \(timeFormatter.string(from: date))"
            }

            // 3. Same week
            if calendar.isDate(date, equalTo: now, toGranularity: .weekOfYear) {
                return dayTimeFormatter.string(from: date)
            }

            // 4. Older / future outside week
            return fullFormatter.string(from: date)
    }
}

#Preview {
    
    TaskRowView(
        task: TaskModel(
            title: "Dummy Title",
            isCompleted: false,
            priority:.medium,
            dueDate: Date()
        )
    )
}
