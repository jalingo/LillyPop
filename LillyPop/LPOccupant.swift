//
//  GameModel.swift
//  LillyPop
//
//  Created by james on 12/21/24.
//

import Foundation

let diceFaces = 20

enum LPIdentity: Int, CaseIterable {
    case kitty, yavno, bully, nerd, jock
    
    func tolerates(_ identity: LPIdentity) -> Bool {
        switch self {
        case .kitty: return false
        case .yavno: return identity != .bully
        case .bully: return identity != .yavno
        case .nerd : return identity != .jock
        case .jock : return identity != .nerd
        }
    }
}

struct LPOccupantLevel: Hashable {
    private var _value = 1
    var value: Int {
        get { _value }
        set { newValue > 0 ? _value = newValue : () }
    }
}

struct LPOccupant: Hashable {
    let identity: LPIdentity
    var health = 0
    var level = LPOccupantLevel()
    
    mutating func resetHealth() { health = level.value }
    
    func roll() -> [Int] {
        var rolls = [Int]()
        for _ in 0..<level.value {
            rolls.append(Int.random(in: 0..<diceFaces))
        }

        return rolls
    }
}
