//
//  LPConsoleView.swift
//  LillyPop
//
//  Created by james on 12/29/24.
//

import SwiftUI

struct LPConsoleView: View {
    @ObservedObject var logger: GameLogger
    let geometry: GeometryProxy

    private var width: CGFloat { geometry.size.width * 0.95 }

    var body: some View {
        ScrollViewReader { scrollViewProxy in
            ScrollView {
                Text(logger.gameLogs.joined(separator: "\n"))
                    .font(.body).colorInvert()
                    .padding()
                    .frame(maxWidth: width, alignment: .leading)
                Spacer()
                    .id(0)
            }
            .frame(height: UIScreen.main.bounds.height * 0.15)
            .background(Color.black.opacity(0.85))
            .cornerRadius(DesignSpec.cornerRadius)
            .onChange(of: logger.logs) { oldValue, newValue in
                scrollViewProxy.scrollTo(0)
            }
        }
    }
}

struct DesignSpec {
    static let cornerRadius     : CGFloat = 8
    static let spacingDefault   : CGFloat = 10
    static let spacingNone      : CGFloat = 0
    static let aspectRatioSquare: CGFloat = 1
    static let lineWidthThin    : CGFloat = 0.2
    static let mapSideLength    : Int = 20
}
