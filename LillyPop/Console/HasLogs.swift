//
//  HasLogs.swift
//  VerticalRPGPrototype
//
//  Created by james on 11/17/24.
//

import Foundation

struct LogEntry: Equatable {
    let msg: String
    let visible: Bool
    var error: Bool = false
    let timestamp = Date.now
}

protocol HasLogs: AnyObject {
    var logs: [LogEntry] { get set }
}

protocol CanLog {
    func display(_ str: String)
    func log(_ str: String)
    func error(_ str: String)
}

extension CanLog where Self: HasLogs {
    func display(_ str: String) {
        let entry = LogEntry(msg: str, visible: true)
        append(entry, prefix: "[PRINT]")
    }

    func log(_ str: String) {
        let entry = LogEntry(msg: str, visible: false)
        append(entry, prefix: "[INFO]")
    }

    func error(_ str: String) {
        var entry = LogEntry(msg: str, visible: false)
        entry.error = true
        append(entry, prefix: "[ERROR]")
    }

    private func append(_ entry: LogEntry, prefix: String) {
        logs.append(entry)
        print(prefix + " " + entry.msg)
    }
}
