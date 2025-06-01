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
    @StateObject private var loginViewModel = LoginViewModel()
    
    var body: some View {
        
        
        TabView {
            Tab("Lost Places", systemImage: "photo.badge.plus") {
                NavigationStack {
                    LostPlaceListView()
                        .navigationTitle("Lost Places")
                       // .foregroundColor(.white)
                }
                
            }
            
            Tab("Karte", systemImage: "map.fill"){
                NavigationStack {
                    MapView()
                        .navigationTitle("Karte")
                }
                
            }
            
            Tab("Favoriten", systemImage: "star.fill"){
                NavigationStack {
                    FavoritesView()
                        .navigationTitle("Favoriten")
                }
                
            }
            
            Tab("Einstellungen", systemImage: "gearshape.fill"){
                NavigationStack {
                    SettingsView()
                        .navigationTitle("Einstellungen")
                }
                
            }
        }
        .environmentObject(loginViewModel)
        .environmentObject(viewModel)
        .environmentObject(imagePickerViewModel)
        .tint(.white)
        
    }
}

#Preview {
    LostPlaceTabView()
}
