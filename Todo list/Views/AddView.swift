//
//  AddView.swift
//  Todo list
//
//  Created by user on 04.04.2026.
//

import SwiftUI
import SwiftData

struct AddView: View {
    @State private var text = ""
    @Query var tasks: [Task]
    @Environment(\.modelContext) var context
    var body: some View {
        NavigationView {
            ScrollView {
                VStack{
                    ZStack {
                        TextEditor(text: $text)
                            .scrollContentBackground(.hidden)
                            .background(Color(red: 0.85, green: 0.85, blue: 0.85))
                            .frame(width: 380, height: 100)
                            .cornerRadius(10)
                            .font(.system(size: 35))
                        if text.isEmpty {
                            Text("Write something here...")
                                .foregroundStyle(Color.black.opacity(0.4))
                        }
                    }
                    ZStack {
                        Button(action: {
                            if !text.isEmpty {
                                context.insert(Task(title: text))
                                text = ""
                            }
                        }) {
                            ZStack{
                                RoundedRectangle(cornerRadius: 10)
                                    .frame(width: 380, height: 80)
                                Image(systemName: "checkmark")
                                    .foregroundStyle(Color.white)
                                    .font(.system(size: 30))
                            }
                            
                        }
                    }
                }
            }
            .navigationTitle("Add task")
        }
      
    }
}

#Preview {
    AddView()
}
