//
//  LPGameBoardVM.swift
//  LillyPop
//
//  Created by james on 12/21/24.
//

import SwiftUI

final class LPGameBoardVM: ObservableObject {
    private var _board: LPGameBoardModel
    private var _cache = [LPGridPoint: LPOccupant]()

    var dimensions: LPGridPoint {
        get { _board.dimensions }
        set { _board.dimensions = newValue }
    }

    var state: [LPGridPoint: LPOccupant] {
        cacheGridState()
        return _cache
    }

    init() {
        let point = LPGridPoint(
            x: DefaultValue.Dimension.x,
            y: DefaultValue.Dimension.y
        )

        self._board = LPGameBoardModel(dimensions: point)
    }

    func occupant(at point: LPGridPoint) -> LPOccupant? {
        cacheGridState()
        return _cache[point]
    }

    func set(occupant: LPOccupant, at point: LPGridPoint) {
        cacheGridState()
        _cache[point] = occupant
        updateGridState()
    }

    func incrementGrid(dimension: LPGridDimension, by value: Int) {
        cacheGridState()
        switch dimension {
        case .x: dimensions = LPGridPoint(x: value, y: dimensions.y)
        case .y: dimensions = LPGridPoint(x: dimensions.x, y: value)
        }

        _board.grid = _board.resetGrid()
        updateGridState()
    }

    func overwriteGridState(_ state: [LPGridPoint: LPOccupant]) {
        _cache = state
        updateGridState()
    }

    private func cacheGridState() {
        _cache.removeAll()
        for y in 0..<dimensions.y {
            for x in 0..<dimensions.x {
                if let occupant = _board.grid[x][y].occupant {
                    let dimension = LPGridPoint(x: x, y: y)
                    _cache[dimension] = occupant
                }
            }
        }
    }
    
    private func updateGridState() {
        guard _cache.isNotEmpty else { return }
        
        for pair in _cache {
            _board.grid[pair.key.x][pair.key.y].occupant = pair.value
        }
    }
}

extension Dictionary {
    var isNotEmpty: Bool { !isEmpty }
}
