//
//  ZomatoApp.swift
//  Zomato
//
//  Created by Gaddam, Nagatejesh on 04/03/26.
//

import SwiftUI

@main
struct ZomatoApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
