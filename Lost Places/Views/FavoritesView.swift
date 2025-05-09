//
//  FavoritesView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var viewModel: LostPlacesViewModel
    @State private var showAddFavorite = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.places.filter { viewModel.favorites.contains($0.id) }) { place in
                    NavigationLink(destination: LostPlaceDetailView(place: place)) {
                        Text(place.name)
                    }
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive) {
                            viewModel.toggleFavorite(place)
                        } label: {
                            Label("Löschen", systemImage: "trash")
                        }
                    }
                }
            }
            .navigationTitle("Favoriten")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: { showAddFavorite = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddFavorite) {
                AddFavoritePlaceView()
                    .environmentObject(viewModel)
            }
        }
    }
}

#Preview {
    FavoritesView()
        .environmentObject(LostPlacesViewModel())
}
