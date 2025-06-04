//
//  MapView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI
import MapKit

struct MapView: View {
    
    @StateObject private var viewModel = MapViewModel()
    @State private var searchText: String = ""
    
    var body: some View {
        ZStack{
            LinearGradient(colors: [.white, .black],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
            .ignoresSafeArea(.all)
            
            VStack {
                HStack {
                    TextField("Adresssuche", text: $searchText)
                        .textFieldStyle(.roundedBorder)
                    Button("Suchen") {
                        self.viewModel.getCoordinates(for: searchText)
                    }
                    
                }
                .padding(.horizontal, 15)
                .padding(.top, 15)
                .disabled(
                    self.viewModel.currentUserCoordinates == nil
                    || self.viewModel.searchedCoordinates == nil
                )
                
                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                }
                
                Map(position: $viewModel.mapCameraPosition) {
                    if let coordinate = viewModel.searchedCoordinates {
                        Marker(searchText, coordinate: coordinate)
                    }
                    
                    if let userCoordinates = viewModel.currentUserCoordinates {
                        Marker("Da bist du!", coordinate: userCoordinates)
                    }
                    
                    if let route = viewModel.route {
                        MapPolyline(route.polyline)
                            .stroke(.red, lineWidth: 3)
                    }
                }
                .mapStyle(.standard)
                .mapControls {
                    MapUserLocationButton()
                }
                .padding()
            }
            
            .onAppear() {
                self.viewModel.requestLocation()
            }
            
        }
        
    }
}

#Preview {
    MapView()
}
