//
//  LostPlaceTabView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI


struct LostPlaceTabView: View {
    @StateObject private var viewModel = LostPlacesViewModel()
    @StateObject private var imagePickerViewModel = ImagePickerViewModel()
    var body: some View {
        
            
            TabView {
                NavigationStack {
                    LostPlaceListView()
                        .navigationTitle("Lost Places")
                }
                .tabItem {
                    Label("Lost Places", systemImage: "photo.badge.plus")
                }
                
                NavigationStack {
                    MapView()
                        .navigationTitle("Karte")
                }
                .tabItem {
                    Label("Karte", systemImage: "map.fill")
                }
                
                NavigationStack {
                    FavoritesView()
                        .navigationTitle("Favoriten")
                }
                .tabItem {
                    Label("Favoriten", systemImage: "star.fill")
                }
                
                NavigationStack {
                    SettingsView()
                        .navigationTitle("Einstellungen")
                }
                .tabItem {
                    Label("Einstellungen", systemImage: "gearshape.fill")
                }
            }
            .environmentObject(viewModel)
            .environmentObject(imagePickerViewModel)
            .tint(.black)
            
        }
    }

#Preview {
    LostPlaceTabView()
}
