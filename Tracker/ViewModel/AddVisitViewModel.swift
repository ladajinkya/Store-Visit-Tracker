//
//  AddVisitViewModel.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import Foundation
import SwiftData
import Combine

@MainActor
final class AddVisitViewModel: ObservableObject {

    @Published var shopName = ""
    @Published var outcome = VisitOutcome.successful
    @Published var note = ""

    @Published var errorMessage: String?

    func saveVisit(
        context: ModelContext
    ) -> Bool {

        let name = shopName.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !name.isEmpty else {

            errorMessage = "Please enter shop name."
            return false
        }

        do {

            let repository = VisitRepository(
                context: context
            )

            _ = try repository.saveVisit(
                shopName: name,
                outcome: outcome.rawValue,
                note: note.trimmingCharacters(
                    in: .whitespacesAndNewlines
                )
            )

            return true

        } catch {

            errorMessage = error.localizedDescription
            return false
        }
    }
}
