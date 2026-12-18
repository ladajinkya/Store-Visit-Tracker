//
//  VisitRespository.swift
//  Tracker
//
//  Created by Mac on 19/12/26.
//
import Foundation
import Combine
import SwiftData
@MainActor
final class VisitRepository: VisitRepositoryProtocol {

    private let context: ModelContext

    init(context: ModelContext) {
        self.context = context
    }

    func fetchVisits() throws -> [Visit] {

        let descriptor = FetchDescriptor<Visit>(
            sortBy: [
                SortDescriptor(
                    \Visit.visitDate,
                    order: .reverse
                )
            ]
        )

        return try context.fetch(descriptor)
    }

    func saveVisit(
        shopName: String,
        outcome: String,
        note: String
    ) throws -> Visit {

        let visit = Visit(
            shopName: shopName,
            outcome: outcome,
            note: note
        )

        context.insert(visit)

        try context.save()

        return visit
    }

    func fetchVisit(id: UUID) throws -> Visit? {

        let descriptor = FetchDescriptor<Visit>(
            predicate: #Predicate {
                $0.id == id
            }
        )

        return try context.fetch(descriptor).first
    }

    func updateSyncStatus(
        id: UUID,
        status: SyncStatus,
        error: String? = nil
    ) throws {

        guard let visit = try fetchVisit(id: id) else {
            return
        }

        visit.syncStatus = status.rawValue
        visit.lastSyncError = error

        try context.save()
    }
    func fetchEligibleVisits(
        now: Date
    ) throws -> [Visit] {

        let visits = try fetchVisits()

        return visits.filter { visit in

            guard visit.syncStatus != SyncStatus.synced.rawValue
            else {
                return false
            }

            if visit.syncStatus == SyncStatus.pending.rawValue {
                return true
            }

            if visit.syncStatus == SyncStatus.failed.rawValue {

                guard visit.retryCount < 5 else {
                    return false
                }

                return (visit.nextRetryAt ?? .distantPast) <= now
            }

            return false
        }
    }

    func markSyncStarted(
        id: UUID,
        now: Date
    ) throws {

        guard let visit = try fetchVisit(id: id) else {
            return
        }

        visit.syncStatus = SyncStatus.pending.rawValue
        visit.lastSyncAttempt = now

        try context.save()
    }

    func markSynced(id: UUID) throws {

        guard let visit = try fetchVisit(id: id) else {
            return
        }

        visit.syncStatus = SyncStatus.synced.rawValue
        visit.nextRetryAt = nil
        visit.lastSyncError = nil

        try context.save()
    }

    func markFailed(
        id: UUID,
        error: String,
        retryDate: Date
    ) throws {

        guard let visit = try fetchVisit(id: id) else {
            return
        }

        visit.retryCount += 1
        visit.syncStatus = SyncStatus.failed.rawValue
        visit.lastSyncError = error
        visit.nextRetryAt = retryDate

        try context.save()
    }
}
