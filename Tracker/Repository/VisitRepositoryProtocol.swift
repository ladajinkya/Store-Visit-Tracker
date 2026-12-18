//
//  VisitRepositoryProtocol.swift
//  Tracker
//
//  Created by Mac on 19/12/26.
//
import Foundation
import Combine
@MainActor
protocol VisitRepositoryProtocol {

    func fetchVisits() throws -> [Visit]

    func saveVisit(
        shopName: String,
        outcome: String,
        note: String
    ) throws -> Visit

    func updateSyncStatus(
        id: UUID,
        status: SyncStatus,
        error: String?
    ) throws

    func fetchVisit(id: UUID) throws -> Visit?
    func fetchEligibleVisits(
        now: Date
    ) throws -> [Visit]

    func markSyncStarted(
        id: UUID,
        now: Date
    ) throws

    func markSynced(id: UUID) throws

    func markFailed(
        id: UUID,
        error: String,
        retryDate: Date
    ) throws
}
