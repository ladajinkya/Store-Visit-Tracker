//
//  SyncService.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import Foundation

@MainActor
final class SyncService {

    private let repository: VisitRepositoryProtocol
    private let api: any VisitAPIProtocol
    private let retryPolicy: RetryPolicy

    private var syncingIDs: Set<UUID> = []

    init(
        repository: VisitRepositoryProtocol,
        api: any VisitAPIProtocol,
        retryPolicy: RetryPolicy = RetryPolicy()
    ) {
        self.repository = repository
        self.api = api
        self.retryPolicy = retryPolicy
    }

    func syncEligibleVisits() async {

        let visits: [Visit]

        do {
            visits = try repository.fetchEligibleVisits(
                now: Date()
            )
        } catch {
            print("Unable to fetch visits: \(error)")
            return
        }

        for visit in visits {

            await syncVisit(id: visit.id)
        }
    }

    func retryVisit(id: UUID) async {

        await syncVisit(
            id: id,
            forceRetry: true
        )
    }

    private func syncVisit(
        id: UUID,
        forceRetry: Bool = false
    ) async {

        guard !syncingIDs.contains(id) else {
            return
        }

        guard let visit = try? repository.fetchVisit(id: id)
        else {
            return
        }

        if visit.syncStatus == SyncStatus.synced.rawValue {
            return
        }

        if !forceRetry &&
            visit.syncStatus == SyncStatus.failed.rawValue {

            guard retryPolicy.canRetry(visit.retryCount),
                  (visit.nextRetryAt ?? .distantPast) <= Date()
            else {
                return
            }
        }

        syncingIDs.insert(id)

        defer {
            syncingIDs.remove(id)
        }

        do {

            let payload = VisitPayload(visit: visit)

            try repository.markSyncStarted(
                id: id,
                now: Date()
            )

            try await api.syncVisit(payload)

            try repository.markSynced(id: id)

            print("Visit synced successfully: \(id)")

        } catch {

            let retryCount = (try? repository.fetchVisit(id: id))?
                .retryCount ?? 0

            let nextAttempt = retryCount + 1

            let delay = retryPolicy.delay(
                for: nextAttempt
            )

            let retryDate = Date().addingTimeInterval(delay)

            do {

                try repository.markFailed(
                    id: id,
                    error: error.localizedDescription,
                    retryDate: retryDate
                )

            } catch {

                print("Failed to persist sync error: \(error)")
            }

            print("Synchronization failed: \(error)")
        }
    }
}
