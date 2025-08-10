//
//  LPGameBoard.swift
//  LillyPop
//
//  Created by james on 12/21/24.
//

import Foundation
import SwiftUI

struct LPGameTile {
    var occupant: LPOccupant?
    
    var color: Color {
        guard let occupant else {
            return .clear
        }
        
        switch occupant.identity {
        case .kitty: return .pink
        case .yavno: return .gray
        case .bully: return .red
        case .nerd : return .green
        case .jock : return .blue
        }
    }
}

struct DefaultValue {
    struct Dimension {
        static let x = 4
        static let y = 3
    }
}

enum LPGridDimension {
    case x, y
}

struct LPGridPoint: Hashable {
    let x: Int
    let y: Int
}

struct LPGameBoardModel {
    var dimensions: LPGridPoint
    
    // TODO: Make this a tree?
    lazy var grid: [[LPGameTile]] = resetGrid()
    
    func resetGrid() -> [[LPGameTile]] {
        (0..<dimensions.y).map { _ in
            Array(repeating: LPGameTile(), count: Int(dimensions.x))
        }
    }
}
