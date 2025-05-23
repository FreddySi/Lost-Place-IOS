//
//  MapViewModel.swift
//  Lost Places
//
//  Created by Frederik Simons on 12.05.25.
//

import Foundation
import MapKit
import SwiftUI
import FirebaseAuth


@MainActor
class MapViewModel: NSObject, ObservableObject, @preconcurrency CLLocationManagerDelegate {
    @Published var searchedCoordinates: CLLocationCoordinate2D?
    @Published var currentUserCoordinates: CLLocationCoordinate2D?
    @Published var route: MKRoute?
    @Published var errorMessage: String?
    @Published var mapCameraPosition: MapCameraPosition = .automatic
    @Published var favoriteLocations: [CLLocationCoordinate2D] = []

    private let locationManager = CLLocationManager()

    override init() {
        super.init()
        self.locationManager.delegate = self
    }

    func requestLocation() {
        self.locationManager.requestWhenInUseAuthorization()
        self.locationManager.startUpdatingLocation()
    }

    func getCoordinates(for searchText: String) {
        Task {
            let placemarks = try? await CLGeocoder().geocodeAddressString(searchText)
            guard let firstPlacemark = placemarks?.first else {
                self.errorMessage = "Adresse konnte nicht gefunden werden"
                return
            }

            if let searchedCoordinates = firstPlacemark.location?.coordinate {
                self.searchedCoordinates = searchedCoordinates
                self.errorMessage = nil
            }
        }
    }

    func calculateRoute() {
        guard
            let source = self.currentUserCoordinates,
            let destination = self.searchedCoordinates
        else {
            self.errorMessage = "Für die Routenberechnung muss der Standort freigegeben und ein Zielort festgelegt werden"
            return
        }

        let request = MKDirections.Request()
        request.source = MKMapItem(placemark: MKPlacemark(coordinate: source))
        request.destination = MKMapItem(placemark: MKPlacemark(coordinate: destination))
        request.transportType = .automobile
        request.highwayPreference = .avoid

        let directions = MKDirections(request: request)

        Task {
            do {
                let response = try await directions.calculate()
                self.route = response.routes.first
                self.errorMessage = nil
            } catch {
                self.errorMessage = "Routenberechnung fehlgeschlagen"
                print(error)
            }
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
       print("Standort aktualisiert: \(String(describing: locations.last))")
        guard let lastLocation = locations.last else { return }
        let coordinates = lastLocation.coordinate
        self.currentUserCoordinates = coordinates

        // Folgt automatisch dem User-Standort
        self.mapCameraPosition = .camera(.init(centerCoordinate: .init(latitude: coordinates.latitude, longitude: coordinates.longitude), distance: 5000.0))
    }
    
//    func addFavorite(name: String, coordinate: CLLocationCoordinate2D) {
//        let newFavorite = FavoriteLocation(name: name, coordinate: coordinate)
//        favoriteLocations.append(newFavorite)
//    }
}

