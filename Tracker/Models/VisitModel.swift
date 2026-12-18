//
//  VisitModel.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import Foundation
import SwiftData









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

    var nextRetryAt: Date?

    var lastSyncError: String?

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

        self.syncStatus = SyncStatus.pending.rawValue

        self.retryCount = 0

        self.lastSyncAttempt = nil
        self.nextRetryAt = nil
        self.lastSyncError = nil
    }
}


import Foundation


