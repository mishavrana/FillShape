//
//  Player.swift
//  PlinkoObjects
//
//  Created by Misha Vrana on 30.05.2024.
//

import Foundation

struct Player: Codable, Identifiable {
    var id: Int
    var name: String?
    var imageURL: String?
    var score: Int
}

struct NoResponse: Codable { }
