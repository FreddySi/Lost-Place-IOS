//
//  FavoritesView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI
import PhotosUI


struct FavoritesView: View {
    @EnvironmentObject var viewModel: LostPlacesViewModel
    @State private var showAddFavorite = false
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.black, .gray],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            NavigationStack {
                VStack{
                    
                    List(viewModel.places.filter { viewModel.favorites.contains(UUID(uuidString: $0.id) ?? UUID()) }) { place in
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
                    
                    .navigationTitle("Favoriten")
                    .toolbar {
                        ToolbarItem(placement: .primaryAction) {
                            Button(action: { showAddFavorite = true }) {
                                Image(systemName: "plus")
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .sheet(isPresented: $showAddFavorite) {
                        AddFavoritePlaceView()
                            .environmentObject(viewModel)
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    FavoritesView()
        .environmentObject(LostPlacesViewModel())
}
