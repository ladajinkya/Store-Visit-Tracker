//
//  SyncStatusView.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import SwiftUI

struct SyncStatusView: View {

    let status: String

    private var syncStatus: SyncStatus {
        SyncStatus(rawValue: status) ?? .pending
    }

    private var statusColor: Color {
        switch syncStatus {
        case .pending:
            return .orange
        case .synced:
            return .green
        case .failed:
            return .red
        }
    }

    var body: some View {

        HStack(spacing: 5) {

            Circle()
                .fill(statusColor)
                .frame(width: 8, height: 8)

            Text(syncStatus.title)
                .font(.caption)
                .foregroundStyle(statusColor)
        }
    }
}
