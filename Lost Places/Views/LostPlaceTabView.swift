//
//  LostPlaceTabView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI


struct LostPlaceTabView: View {
    @StateObject private var viewModel = LostPlacesViewModel()
    var body: some View {
        
            
            TabView {
                NavigationStack {
                    LostPlaceListView()
                        .navigationTitle("Lost Places")
                }
                .tabItem {
                    Label("Bilder", systemImage: "photo.badge.plus")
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
            .environmentObject(LostPlacesViewModel())
            .tint(.black)
            
        }
    }

#Preview {
    LostPlaceTabView()
}
