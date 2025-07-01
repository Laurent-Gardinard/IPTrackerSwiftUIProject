//
//  NetworkManager.swift
//  IPTracker
//
//  Created by Lokmane Deramchia (Étudiant) on 2025-07-01.
//

import Foundation

class NetworkManager {
    static let shared = NetworkManager()

    private let apiKey = "at_N812JEyZnBV4SuHS7pGkq1AzWH5WI"
    private let baseURL = "https://geo.ipify.org/api/v2/country,city"

    func fetchGeoData(for ip: String, completion: @escaping (Result<GeoData, Error>) -> Void) {
        let urlString: String

        if ip.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            urlString = "\(baseURL)?apiKey=\(apiKey)"
        } else {
            urlString = "\(baseURL)?apiKey=\(apiKey)&ipAddress=\(ip)"
        }

        guard let url = URL(string: urlString) else {
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            if let data = data {
                do {
                    let geoData = try JSONDecoder().decode(GeoData.self, from: data)
                    completion(.success(geoData))
                } catch {
                    completion(.failure(error))
                }
            }
        }.resume()
    }
}
