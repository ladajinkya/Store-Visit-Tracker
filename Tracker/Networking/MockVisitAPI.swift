//
//  MockVisitAPI.swift
//  Tracker
//
//  Created by Mac on 19/12/26.
//
import Foundation
import Combine
import SwiftData

actor MockVisitAPI: VisitAPIProtocol {

    func syncVisit(
        _ payload: VisitPayload
    ) async throws {

        // Simulate network latency
        try await Task.sleep(
            for: .seconds(1)
        )

        // Simulate random API failure
        let success = Int.random(in: 1...100) <= 70

        guard success else {

            throw URLError(
                .networkConnectionLost
            )
        }

        print("""
        ---------------------------
        MOCK API SUCCESS
        Shop: \(payload.shopName)
        ID: \(payload.id)
        ---------------------------
        """)
    }
}
