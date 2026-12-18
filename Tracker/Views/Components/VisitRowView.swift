//
//  VisitRowView.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import SwiftUI

struct VisitRowView: View {

    let visit: Visit
    let onRetry: () -> Void

    var body: some View {

        VStack(alignment: .leading, spacing: 10) {

            HStack {

                Text(visit.shopName)
                    .font(.headline)

                Spacer()

                SyncStatusView(
                    status: visit.syncStatus
                )
            }

            Text(visit.outcome)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            if !visit.note.isEmpty {

                Text(visit.note)
                    .font(.body)
                    .foregroundStyle(.secondary)
            }

            HStack {

                Text(
                    visit.visitDate,
                    format: .dateTime.hour().minute()
                )

                Spacer()

                if visit.syncStatus == SyncStatus.failed.rawValue {

                    Button("Retry", action: onRetry)
                        .font(.caption)
                }
            }
            .font(.caption)
        }
        .padding(.vertical, 8)
    }
}
