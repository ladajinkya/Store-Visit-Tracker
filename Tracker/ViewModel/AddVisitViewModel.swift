//
//  AddVisitViewModel.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import Foundation
import SwiftData

@MainActor
final class AddVisitViewModel: ObservableObject {

    @Published var shopName = ""
    @Published var outcome = VisitOutcome.successful
    @Published var note = ""

    @Published var errorMessage: String?

    func saveVisit(
        context: ModelContext
    ) -> Bool {

        let trimmedShopName = shopName.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedShopName.isEmpty else {
            errorMessage = "Please enter shop name."
            return false
        }

        let visit = Visit(
            shopName: trimmedShopName,
            outcome: outcome.rawValue,
            note: note.trimmingCharacters(
                in: .whitespacesAndNewlines
            )
        )

        context.insert(visit)

        do {
            try context.save()
            return true
        } catch {
            errorMessage = "Unable to save visit: \(error.localizedDescription)"
            return false
        }
    }
}
