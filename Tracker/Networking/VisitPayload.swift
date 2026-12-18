//
//  VisitPayload.swift
//  Tracker
//
//  Created by Mac on 19/12/26.
//
import Foundation

struct VisitPayload: Codable, Sendable {

    let id: UUID
    let shopName: String
    let outcome: String
    let note: String
    let visitDate: Date

    init(visit: Visit) {
        self.id = visit.id
        self.shopName = visit.shopName
        self.outcome = visit.outcome
        self.note = visit.note
        self.visitDate = visit.visitDate
    }
}
