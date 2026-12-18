//
//  VisitModel.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import Foundation
import SwiftData
protocol VisitAPIProtocol {

    func syncVisit(_ visit: Visit) async throws
}
final class MockVisitAPI: VisitAPIProtocol {

    func syncVisit(_ visit: Visit) async throws {

        try await Task.sleep(
            nanoseconds: 1_000_000_000
        )

        // Simulate network failure
        let success = Bool.random()

        guard success else {
            throw URLError(.networkConnectionLost)
        }

        print("Visit synced: \(visit.shopName)")
    }
}
@Model
final class Visit {

    @Attribute(.unique)
    var id: UUID

    var shopName: String
    var outcome: String
    var note: String

    var visitDate: Date

    var syncStatus: String

    var retryCount: Int

    var lastSyncAttempt: Date?

    init(
        shopName: String,
        outcome: String,
        note: String
    ) {
        self.id = UUID()
        self.shopName = shopName
        self.outcome = outcome
        self.note = note
        self.visitDate = Date()
        self.syncStatus = "pending"
        self.retryCount = 0
        self.lastSyncAttempt = nil
    }
}
