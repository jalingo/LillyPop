//
//  LPGameTurn.swift
//  LillyPop
//
//  Created by james on 12/21/24.
//

struct LPGameTurn {
    let index: Int
    let boardState: [LPGridPoint: LPOccupant]
    let current: LPIdentity
    let point: LPGridPoint
    let actions: [String]

    var description: String {
        "\(current) placed at \(point)" + actions.map {
            "\n\($0)"
        }.joined()
    }
}
