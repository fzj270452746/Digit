//
//  DigitImages.swift
//  Digit
//
//  Created by Zhao on 2025/10/28.
//

import UIKit

// MARK: - Mahjong Tile Model
struct MahjongTileEntity {
    let tileImage: UIImage
    let chromaCategory: TileChromaType
    let numericValue: Int
}

// MARK: - Tile Type Enumeration
enum TileChromaType: String, CaseIterable {
    case bamboo = "Bamboo"
    case character = "Character"
    case circle = "Circle"
}

// MARK: - Mahjong Tile Repository
class MahjongTileRepository {
    static let shared = MahjongTileRepository()
    
    func fetchTileCollection(for chromaType: TileChromaType) -> [MahjongTileEntity] {
        switch chromaType {
        case .bamboo:
            return generateBambooTiles()
        case .character:
            return generateCharacterTiles()
        case .circle:
            return generateCircleTiles()
        }
    }
    
    func generateBambooTiles() -> [MahjongTileEntity] {
        return (1...9).compactMap { numericValue in
            guard let tileImage = UIImage(named: "digitA \(numericValue)") else { return nil }
            return MahjongTileEntity(tileImage: tileImage, chromaCategory: .bamboo, numericValue: numericValue)
        }
    }
    
    func generateCharacterTiles() -> [MahjongTileEntity] {
        return (1...9).compactMap { numericValue in
            guard let tileImage = UIImage(named: "digitB \(numericValue)") else { return nil }
            return MahjongTileEntity(tileImage: tileImage, chromaCategory: .character, numericValue: numericValue)
        }
    }
    
    func generateCircleTiles() -> [MahjongTileEntity] {
        return (1...9).compactMap { numericValue in
            guard let tileImage = UIImage(named: "digitC \(numericValue)") else { return nil }
            return MahjongTileEntity(tileImage: tileImage, chromaCategory: .circle, numericValue: numericValue)
        }
    }
}

