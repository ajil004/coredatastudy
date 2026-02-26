//
//  ContentView.swift
//  coredatastudy
//
//  Created by AJIL A on 15/10/25.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Item.date, ascending: true)],
        animation: .default)
    private var items: FetchedResults<Item>
    @State private var newNoteTitle = ""
    var body: some View {
        
        NavigationView {
            VStack{
                
                HStack {
                    TextField("Enter note title", text: $newNoteTitle)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    Button(action: addItem) {
                        Label("Add", systemImage: "plus.circle.fill")
                    }
                    .disabled(newNoteTitle.isEmpty)
                }}
           List {
            ForEach(item) { Item in
            VStack(alignment: .leading) {
            Text(Item.title ?? "Untitled")
            .font(.headline)
            Text(Item.date ?? Date(), style: .date)
            .font(.subheadline)
                foregroundColor(.gray)
                }
                }
                .onDelete(perform: deleteNotes)
                }
                }
                .navigationTitle("My Notes")
                .toolbar {
                EditButton()
                }
                }
                }
                
          
    
//    }
//}

    private func addItem() {
        withAnimation {
            let newItem = Item(context: viewContext)
            newItem.date = Date()
            newItem.title = "my note"

            do {
                try viewContext.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nsError = error as NSError
                fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
            }
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            offsets.map { items[$0] }.forEach(viewContext.delete)

            do {
                try viewContext.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nsError = error as NSError
                fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
            }
        }
    }
}

private let itemFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .short
    formatter.timeStyle = .medium
    return formatter
}()

#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
