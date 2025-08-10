//
//  GameLogger.swift
//  VerticalRPGPrototype
//
//  Created by james on 11/17/24.
//

import SwiftUI

class GameLogger: ObservableObject, HasLogs, CanLog {

    // MARK: - HasLogs

    @Published var logs = [LogEntry]()

    var gameLogs: [String] {
        logs
            .filter { $0.visible }
            .map { $0.msg }
    }
}
