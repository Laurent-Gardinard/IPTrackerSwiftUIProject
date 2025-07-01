//
//  GeoData.swift
//  IPTracker
//
//  Created by Lokmane Deramchia (Étudiant) on 2025-07-01.
//

import Foundation

struct GeoData: Codable {
    let ip: String
    let location: Location
    let isp: String

    struct Location: Codable {
        let city: String
        let postalCode: String
        let timezone: String
        let lat: Double
        let lng: Double
    }
}
