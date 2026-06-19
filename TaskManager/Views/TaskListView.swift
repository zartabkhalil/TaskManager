//
//  TaskListView.swift
//  TaskManager
//
//  Created by Zartab Khalil on 15/06/2026.
//

import SwiftUI
import SwiftData


struct TaskListView: View {
    @StateObject var taskViewModel: TaskListViewModel
    
    @Query private  var tasks:[TaskModel]
    @State private var showingAddTask = false
    @State private var searchText = ""
    @State private var priorityFilter:Priority?
   
    var filteredTask:[TaskModel] {
        
        return tasks.filter{ task in
            let matchSearch = searchText.isEmpty || task.title.localizedCaseInsensitiveContains(searchText)
        
            let matchedPri = priorityFilter == nil || task.priority == priorityFilter
            
            return matchSearch && matchedPri
        }
    }
    
    var body: some View {
        NavigationStack{
            
            List{
                ForEach(filteredTask){item in
                    TaskRowView(task: item)
                        .listRowInsets(
                            EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0)
                        )
                        .onTapGesture {
                            
                            taskViewModel.toggleCompletion(for: item)
                            
                            
                        }
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                }
                
                
                .onDelete{ indexSet in
                    indexSet.forEach {index in
                        let task = filteredTask[index]
                        
                        taskViewModel.deleteTask(for: task)
                        
                        
                        
                    }
                    
                }
            }
            
            .navigationTitle("My Tasks")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing){
                    Button {
                        showingAddTask = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .imageScale(.large)
                    }
                }
                
                ToolbarItem(placement: .topBarLeading) {
                    
                    Picker("Priority",selection: $priorityFilter){
                        Text("All").tag(nil as Priority?)
                        ForEach(Priority.allCases,id:\.self){ priority in
                            Text(priority.title)
                                .tag(priority)
                        }
                    }.pickerStyle(.menu)
                    
                }
                
                
            }
            .searchable(text: $searchText)
            
            
        }
        
        .sheet(isPresented:$showingAddTask){
            
            AddTaskView(taskViewModel:taskViewModel)
            
            
        }
    }
    
}

#Preview {
    let container = try! ModelContainer(
        for: TaskModel.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    
    let context = ModelContext(container)
    context.insert(
        TaskModel(
            title: "Learn SwiftUI",
            isCompleted: false,
            priority: .high,
            dueDate: nil
        )
    )
    
    
    
    return TaskListView(
        taskViewModel: TaskListViewModel(modelContext: context)
    )
    .modelContainer(container)
}
