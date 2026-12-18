//
//  NetworkMonitor.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import Foundation
import Network
import Combine

@MainActor
final class NetworkMonitor: ObservableObject {

    @Published private(set) var isConnected = false

    private let monitor = NWPathMonitor()

    private let queue = DispatchQueue(
        label: "FieldVisit.NetworkMonitor"
    )

    init() {

        monitor.pathUpdateHandler = { [weak self] path in

            Task { @MainActor in

                self?.isConnected = (
                    path.status == .satisfied
                )
            }
        }

        monitor.start(queue: queue)
    }

    deinit {
        monitor.cancel()
    }
}
