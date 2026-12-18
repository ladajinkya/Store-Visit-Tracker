//
//  RetryPolicy.swift
//  Tracker
//
//  Created by Mac on 19/12/26.
//
import Foundation
import Combine
struct RetryPolicy {

    let maximumRetries = 5

    func delay(for retryCount: Int) -> TimeInterval {

        let exponent = min(max(retryCount - 1, 0), 20)

        let calculatedDelay = 2.0 * pow(
            2.0,
            Double(exponent)
        )

        return min(calculatedDelay, 30)
    }

    func canRetry(_ retryCount: Int) -> Bool {
        retryCount < maximumRetries
    }
}
