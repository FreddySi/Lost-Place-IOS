//
//  LostPlacesViewModel.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import Foundation
import Combine


class LostPlacesViewModel: ObservableObject {
    @Published var places: [LostPlace] = []
    @Published var favorites: Set<UUID> = []
    
    init() {
        loadPlaces()
        loadFavorites()
    }
    func addFavoritePlace(name: String, street: String, houseNumber: String, postalCode: String, city: String) {
        let newPlace = LostPlace(
            id: UUID(),
            name: name,
            description: "Adresse: \(street) \(houseNumber), \(postalCode) \(city)",
            imageName: "placeholder-image", // set a default placeholder image in Assets
            latitude: 0.0,
            longitude: 0.0
        )
        places.append(newPlace)
        toggleFavorite(newPlace)
    }
    
    private func loadPlaces() {
        guard let url = Bundle.main.url(forResource: "lostplaces", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([LostPlace].self, from: data)
        else { return }
        places = decoded
    }
    
    func toggleFavorite(_ place: LostPlace) {
        if favorites.contains(place.id) {
            favorites.remove(place.id)
        } else {
            favorites.insert(place.id)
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
}

