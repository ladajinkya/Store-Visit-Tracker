//
//  VisitListViewModel.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import Foundation
import SwiftData
import Combine

@MainActor
final class VisitListViewModel: ObservableObject {

    @Published var visits: [Visit] = []

    private var repository: VisitRepository?
    private var syncService: SyncService?

    private let api = MockVisitAPI()

    func configure(context: ModelContext) {

        guard syncService == nil else {
            return
        }

        let repository = VisitRepository(
            context: context
        )

        self.repository = repository

        self.syncService = SyncService(
            repository: repository,
            api: api
        )
    }
    func refresh() {
        do {
            let allVisits = try repository?.fetchVisits() ?? []

            print("Total visits in database: \(allVisits.count)")

            visits = allVisits

        } catch {
            print("Unable to refresh visits: \(error)")
        }
    }
//    func refresh() {
//
//        do {
//
//            let allVisits = try repository?.fetchVisits() ?? []
//
//            visits = allVisits.filter {
//                Calendar.current.isDateInToday($0.visitDate)
//            }
//
//        } catch {
//
//            print("Unable to refresh visits: \(error)")
//        }
//    }

    func synchronize() async {

        await syncService?.syncEligibleVisits()

        refresh()
    }

    func retryVisit(id: UUID) async {

        await syncService?.retryVisit(id: id)

        refresh()
    }
}
