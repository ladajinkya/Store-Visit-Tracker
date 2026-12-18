//
//  VisitOutcome.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import Foundation

enum VisitOutcome: String, CaseIterable, Identifiable {
    case successful = "Successful"
    case customerUnavailable = "Customer Unavailable"
    case orderCollected = "Order Collected"
    case followUpRequired = "Follow-up Required"
    case unsuccessful = "Unsuccessful"

    var id: String { rawValue }
}
