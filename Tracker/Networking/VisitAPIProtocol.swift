//
//  VisitAPIProtocol.swift
//  Tracker
//
//  Created by Mac on 19/12/26.
//
import Foundation
import Combine

protocol VisitAPIProtocol: Sendable {

    func syncVisit(
        _ payload: VisitPayload
    ) async throws
}
