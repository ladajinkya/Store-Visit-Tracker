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

        do {
            container = try ModelContainer(
                for: Visit.self
            )
        } catch {
            fatalError(
                "Failed to initialize SwiftData: \(error)"
            )
        }
    }
}
