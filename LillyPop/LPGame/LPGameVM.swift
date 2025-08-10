//
//  LPGameViewModel.swift
//  LillyPop
//
//  Created by james on 12/21/24.
//

import SwiftUI

final class LPGameVM: ObservableObject {

    let board   = LPGameBoardVM()
    var history = [LPGameTurn]()
    lazy var current: LPIdentity = randomIdentity
    
    // MARK: - Event Driven System
    
    private var randomIdentity: LPIdentity {
        let count = LPIdentity.allCases.count
        let index = Int.random(in: 0..<count)
        return LPIdentity(rawValue: index) ?? .kitty
    }
    
    // This is vital to async <-> sync context switching
    private var tapsAreUnlocked = true
    
    /// This will be the core of event driven system
    func handle(tapAt point: LPGridPoint) {
        guard tapsAreUnlocked else { return }
        guard board.occupant(at: point) == nil else { return }
        guard acceptableRangeContains(point) else { return }

        tapsAreUnlocked = false

        // Assign current identity to tile
        let occupant = LPOccupant(identity: current)
        board.set(occupant: occupant, at: point)
        
        // Spawn New Identities
        spawnNewIdentities()
        
        // Action resolution
        actions.removeAll()
        // _
        
        // Save current turn
        saveCurrentTurn(point: point)
        
        // Prepare for next turn
        current = randomIdentity
        tapsAreUnlocked = true
    }
    
    private func acceptableRangeContains(_ point: LPGridPoint) -> Bool {
        point.x <= board.dimensions.x && point.x >= board.dimensions.x &&
        point.y <= board.dimensions.y && point.y >= board.dimensions.y
    }

    private func spawnNewIdentities() {
        
    }
    
    // MARK: - Action Resolution

    var actions = [String]()
    
    func resolveCombat(_ lhs: LPOccupant, _ rhs: LPOccupant) {
//        _
    }
    
    func resolveConflict(lhs: LPOccupant, rhs: LPOccupant) -> (lhs: LPOccupant, rhs: LPOccupant) {
        let occupantRight = resolve(rolls: lhs.roll(), against: rhs)
        let occupantLeft  = resolve(rolls: rhs.roll(), against: lhs)
        
        return (occupantLeft, occupantRight)
    }

    func resolve(rolls: [Int], against occupant: LPOccupant) -> LPOccupant {
        var mutableOccupant = occupant
        for roll in rolls {
            mutableOccupant.health -= roll > occupant.level.value ? 1 : 0
        }

        actions.append("\(occupant.identity) took \(occupant.health - mutableOccupant.health) dmg at \(occupant)")
        return mutableOccupant
    }
    
    // MARK: - Post Resolution Actions
    
    private func saveCurrentTurn(point: LPGridPoint) {
        let turn = LPGameTurn(
            index: history.count,
            boardState: board.state,
            current: current,
            point: point,
            actions: actions
        )
        history.append(turn)
    }
}
