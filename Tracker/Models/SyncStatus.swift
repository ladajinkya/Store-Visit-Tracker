
//
//  SyncStatus.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import Foundation
enum SyncStatus: String {
    case pending
    case synced
    case failed

    var title: String {
        switch self {
        case .pending: return "Pending"
        case .synced: return "Synced"
        case .failed: return "Failed"
        }
    }
}
