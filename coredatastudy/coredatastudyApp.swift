//
//  coredatastudyApp.swift
//  coredatastudy
//
//  Created by AJIL A on 15/10/25.
//

import SwiftUI
import CoreData

@main
struct coredatastudyApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
