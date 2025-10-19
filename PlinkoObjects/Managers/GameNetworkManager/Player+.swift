//
//  Player+.swift
//  PlinkoObjects
//
//  Created by Mykhailo Vrana on 20.10.2025.
//

import Foundation

extension PlayerDTO {
    func mapped() -> Player {
        Player(
            id: UUID().uuidString,
            name: name,
            imageURL: imageURL,
            score: score
        )
    }
}
