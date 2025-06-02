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
    @EnvironmentObject var loginViewModel: LoginViewModel
    @State private var showAddFavorite = false
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.white, .black],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()

//                .ignoresSafeArea(.all)
            
                
                    
            List(loginViewModel.user?.lostPlaces ?? []) { place in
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
                    .listStyle(.plain)
                    .navigationTitle("Favoriten").tint(.white)
                   // .foregroundColor(.white)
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
                            .presentationDragIndicator(.visible)
                    }
                
                .padding()
            
        }
    }
}

#Preview {
    FavoritesView()
        .environmentObject(LostPlacesViewModel())
}
