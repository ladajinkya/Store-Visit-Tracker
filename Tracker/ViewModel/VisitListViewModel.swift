//
//  VisitListViewModel.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import Foundation
import SwiftData

@MainActor
final class VisitListViewModel: ObservableObject {

    @Published var visits: [Visit] = []

    func fetchTodayVisits(
        context: ModelContext
    ) {

        let calendar = Calendar.current
        let startOfDay = calendar.startOfDay(
            for: Date()
        )

        guard let endOfDay = calendar.date(
            byAdding: .day,
            value: 1,
            to: startOfDay
        ) else {
            return
        }

        let descriptor = FetchDescriptor<Visit>(
            predicate: #Predicate {
                $0.visitDate >= startOfDay &&
                $0.visitDate < endOfDay
            },
            sortBy: [
                SortDescriptor(
                    \Visit.visitDate,
                    order: .reverse
                )
            ]
        )

        do {
            visits = try context.fetch(descriptor)
        } catch {
            print("Failed to fetch visits: \(error)")
        }
    }
}
