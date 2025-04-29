//
//  LostPlaceTabView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI


struct LostPlaceTabView: View {
    var body: some Scene {
            WindowGroup {
                TabView {
                    NavigationStack {
                        LostPlaceListView()
                            .navigationTitle("Lost Places")
                    }
                    .tabItem {
                        Label("Entdecken", systemImage: "magnifyingglass")
                    }
                    
                    NavigationStack {
                        MapOverviewView()
                            .navigationTitle("Karte")
                    }
                    .tabItem {
                        Label("Karte", systemImage: "map")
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
                        Label("Einstellungen", systemImage: "gear")
                    }
                }
                .environmentObject(viewModel)
                .tint(.orange)
            }
        }
    }

#Preview {
    LostPlaceTabView()
}
