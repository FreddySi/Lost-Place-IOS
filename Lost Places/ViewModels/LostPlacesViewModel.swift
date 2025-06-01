//
//  LostPlacesViewModel.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import Foundation
import Combine


class LostPlacesViewModel: ObservableObject {
    @Published var places: [LostPlaces] = []
    @Published var favorites: Set<UUID> = []
    
    init() {
        loadPlaces()
        loadFavorites()
    }
    func addFavoritePlace(name: String, street: String, houseNumber: String, postalCode: String, city: String) {
        let newPlace = LostPlaces(
           // id: UUID(),
            name: name,
            description: "Adresse: \(street) \(houseNumber), \(postalCode) \(city)",
            //imageName: "placeholder-image",
            latitude: 0.0,
            longitude: 0.0
        )
        places.append(newPlace)
        toggleFavorite(newPlace)
    }
    
    private func loadPlaces() {
        guard let url = Bundle.main.url(forResource: "lostplaces", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([LostPlaces].self, from: data)
        else { return }
        places = decoded
    }
    
    func toggleFavorite(_ place: LostPlaces) {
        if favorites.contains(UUID(uuidString: place.id) ?? UUID()) {
            favorites.remove(UUID(uuidString: place.id) ?? UUID())
        } else {
            favorites.insert(UUID(uuidString: place.id) ?? UUID())
        }
        saveFavorites()
    }
    
    private func loadFavorites() {
        let saved = UserDefaults.standard.array(forKey: "favorites") as? [String] ?? []
        favorites = Set(saved.compactMap { UUID(uuidString: $0) })
    }
    
    private func saveFavorites() {
        let ids = favorites.map { $0.uuidString }
        UserDefaults.standard.set(ids, forKey: "favorites")
    }
    func addImageUrl(_ url: String, to place: LostPlaces) {
            if let index = places.firstIndex(where: { $0.id == place.id }) {
               // places[index].imageUrl = url
                // Speichern z.B. mit Firestore oder lokal
            }
        }
    func addUserImage(_ url: String, to place: LostPlaces) {
            if let index = places.firstIndex(where: { $0.id == place.id }) {
                places[index].userImages.append(url)
            }
        }
}

