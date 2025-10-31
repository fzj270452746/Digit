//
//  GameRecordArchiveManager.swift
//  Digit
//
//  Created by Zhao on 2025/10/28.
//

import Foundation

// MARK: - Game Record Entity
struct GameRecordEntity: Codable {
    let recordIdentifier: String
    let scoreValue: Int
    let timestampDate: Date
    let chromaTypeUsed: String
    
    init(scoreValue: Int, timestampDate: Date, chromaTypeUsed: String) {
        self.recordIdentifier = UUID().uuidString
        self.scoreValue = scoreValue
        self.timestampDate = timestampDate
        self.chromaTypeUsed = chromaTypeUsed
    }
}

// MARK: - Game Record Archive Manager
class GameRecordArchiveManager {
    static let shared = GameRecordArchiveManager()
    
    let archiveStorageKey = "MahjongGameRecordArchive"
    
    func fetchAllRecords() -> [GameRecordEntity] {
        guard let encodedData = UserDefaults.standard.data(forKey: archiveStorageKey) else {
            return []
        }
        
        do {
            let records = try JSONDecoder().decode([GameRecordEntity].self, from: encodedData)
            return records.sorted { $0.timestampDate > $1.timestampDate }
        } catch {
            print("Failed to decode records: \(error)")
            return []
        }
    }
    
    func appendRecord(_ record: GameRecordEntity) {
        var existingRecords = fetchAllRecords()
        existingRecords.append(record)
        
        do {
            let encodedData = try JSONEncoder().encode(existingRecords)
            UserDefaults.standard.set(encodedData, forKey: archiveStorageKey)
        } catch {
            print("Failed to encode records: \(error)")
        }
    }
    
    func removeRecord(withIdentifier identifier: String) {
        var existingRecords = fetchAllRecords()
        existingRecords.removeAll { $0.recordIdentifier == identifier }
        
        do {
            let encodedData = try JSONEncoder().encode(existingRecords)
            UserDefaults.standard.set(encodedData, forKey: archiveStorageKey)
        } catch {
            print("Failed to encode records: \(error)")
        }
    }
    
    func purgeAllRecords() {
        UserDefaults.standard.removeObject(forKey: archiveStorageKey)
    }
}

