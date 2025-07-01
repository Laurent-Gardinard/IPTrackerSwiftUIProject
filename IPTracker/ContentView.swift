//
//  ContentView.swift
//  IPTracker
//
//  Created by Lokmane Deramchia (Étudiant) on 2025-07-01.
//
import SwiftUI
import MapKit

struct ContentView: View {
    @State private var ipAddress: String = ""
    @State private var geoData: GeoData? = nil
    @State private var errorMessage: String?

    var body: some View {
        ZStack {
            if let geo = geoData {
                MapView(coordinate: CLLocationCoordinate2D(
                    latitude: geo.location.lat,
                    longitude: geo.location.lng
                ))
                .edgesIgnoringSafeArea(.all)
            } else {
                Color.gray.opacity(0.1)
                    .edgesIgnoringSafeArea(.all)
            }

            VStack(spacing: 16) {
                VStack(spacing: 12) {
                    Text("IP Address Tracker")
                        .font(.headline)
                        .foregroundColor(.white)

                    HStack {
                        TextField("Enter IP", text: $ipAddress)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .keyboardType(.decimalPad)

                        Button(action: {
                            fetchData(ip: ipAddress)
                        }) {
                            Image(systemName: "arrow.right")
                                .foregroundColor(.white)
                                .frame(width: 44, height: 44)
                                .background(Color.black)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                    }
                }
                .padding()
                .background(
                    LinearGradient(gradient: Gradient(colors: [Color.blue, Color.purple]),
                                   startPoint: .topLeading,
                                   endPoint: .bottomTrailing)
                        .cornerRadius(16)
                )
                .padding(.horizontal)

                if let geo = geoData {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("IP ADDRESS")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text(geo.ip)
                            .font(.headline)

                        Text("LOCATION")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text("\(geo.location.city), \(geo.location.postalCode)")

                        Text("TIMEZONE")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text("UTC \(geo.location.timezone)")

                        Text("ISP")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text(geo.isp)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .cornerRadius(20)
                    .padding(.horizontal)
                }

                Spacer()
            }
        }
        .onAppear {
            fetchData()
        }
    }

    func fetchData(ip: String? = nil) {
        let targetIP = ip?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        NetworkManager.shared.fetchGeoData(for: targetIP) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let data):
                    self.geoData = data
                    self.errorMessage = nil
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    self.geoData = nil
                }
            }
        }
    }
}
