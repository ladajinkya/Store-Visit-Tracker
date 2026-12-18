//
//  Persistence.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import Foundation
import SwiftData

@MainActor
final class PersistenceController {

    static let shared = PersistenceController()
    
    let container: ModelContainer

    private init() {

        let schema = Schema([
            Visit.self
        ])

        let configuration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false
        )

        do {
            container = try ModelContainer(
                for: schema,
                configurations: [configuration]
            )
        } catch {
            fatalError(
                "Could not create ModelContainer: \(error)"
            )
        }
    }
}
