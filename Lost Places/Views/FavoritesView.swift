//
//  FavoritesView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var viewModel: LostPlacesViewModel
    
    var body: some View {
        List {
            ForEach(viewModel.places.filter { viewModel.favorites.contains($0.id) }) { place in
//                NavigationLink(value: place) {
                    Text(place.name)
                //}
            }
        }
        .navigationDestination(for: LostPlace.self) { place in
            LostPlaceDetailView(place: place)
        }
    }
}


#Preview {
    FavoritesView()
}
