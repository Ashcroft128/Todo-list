//
//  ContentView.swift
//  Todo list
//
//  Created by user on 04.04.2026.
//

import SwiftUI
import SwiftData

struct FirstView: View {
    @Query var tasks: [Task]
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.modelContext) var context
    var body: some View {
        NavigationView {
            List {
                ForEach(tasks) { task in
                    HStack{
                        Button(action:{
                            task.isDone.toggle()
                        }) {
                            Image(systemName: task.isDone ? "circle.fill" : "circle")
                        }
                        Text(task.title)
                    }
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        let task = tasks[index]
                        context.delete(task)
                    }
                }
            }
            .navigationTitle("Todo List")
            .navigationBarItems(
                leading: EditButton(),
                trailing: NavigationLink("Add", destination: AddView())
            )
        }
        .onChange(of: scenePhase) {_, phase in
            if phase == .background {
                for task in tasks {
                    if task.isDone {
                        context.delete(task)
                    }
                }
            }
        }
    }
}

#Preview {
    FirstView()
}
