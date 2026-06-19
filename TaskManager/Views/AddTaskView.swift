//
//  AddTaskView.swift
//  TaskManager
//
//  Created by Zartab Khalil on 15/06/2026.
//

import SwiftUI

struct AddTaskView: View {
    @Environment(\.dismiss) var dismiss
    @State private var title:String = ""
    @State private var priority:Priority = .medium
    @State private var hasDueDate:Bool = false
    @State private var dueDate:Date = Date()
    
    @ObservedObject var taskViewModel:TaskListViewModel
    
    var body: some View {
        NavigationStack{
            Form{
                TextField(text: $title) {
                    Text("Task Title")
                        .font(.callout)
                    
                }
                Picker("Priority",selection: $priority){
                    ForEach(Priority.allCases,id:\.self){ priority in
                        Text(priority.title)
                            .tag(priority)
                    }
                }
                .pickerStyle(.segmented)
                
                Toggle("Set due date",isOn: $hasDueDate)
                    .onChange(of: hasDueDate) { oldValue, newValue in
                        if(newValue == true) {
                            NotificationManager.shared.requestPermission()
                        }
                    }
                
                if(hasDueDate){
                    DatePicker(
                        "Due Date",
                        selection: $dueDate,
                        
                    )
                      
                }
            }
            .navigationTitle("New Task")
            .toolbar {
                ToolbarItem(placement:.cancellationAction) {
                    Button("Cancel"){
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save"){
                       taskViewModel
                            .addTask(
                                title: title,
                                priority:priority,
                                dueDate:hasDueDate
                                ? dueDate : nil)
                        
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                    
                }
            }
        }
        
    }
}


