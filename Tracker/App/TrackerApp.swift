//
//  TrackerApp.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import SwiftUI
import SwiftData

@main
struct TrackerApp: App {

    var body: some Scene {
            WindowGroup {
                VisitListView()
            }
            .modelContainer(
                PersistenceController.shared.container
            )
        }
}
