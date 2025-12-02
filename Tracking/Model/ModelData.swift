//
//  ModelData.swift
//  Tracking
//
//  Created by Ahmed Abd El mged on 23/02/2022.
//

import Foundation

// MARK: - Welcome
struct TestModel: Codable {
    let updateTime: String
    let receivedDate: String?
    let speed, path: String
    let latitude, longitude: Double
    let parking: Bool
    let parkingTime, offlineFrom: String?
    let online: Bool
    let status: String
    let engine: Bool
    let battery: String
    let defense, exBattery: Bool
    
    enum CodingKeys: String, CodingKey {
        case updateTime = "updateTime"
        case receivedDate = "receivedDate"
        case speed = "speed"
        case path = "path"
        case latitude = "latitude"
        case longitude = "longitude"
        case parking = "parking"
        case parkingTime = "parkingTime"
        case offlineFrom = "offlineFrom"
        case online = "online"
        case status = "status"
        case engine = "engine"
        case battery = "battery"
        case defense = "defense"
        case exBattery = "exBattery"

        
        
    }
}
