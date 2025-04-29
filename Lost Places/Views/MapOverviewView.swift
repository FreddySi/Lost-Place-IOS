//
//  MapOverviewView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI
import MapKit

struct MapOverviewView: View {
    @EnvironmentObject var viewModel: LostPlacesViewModel
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 51.1657, longitude: 10.4515), // Germany center
        span: MKCoordinateSpan(latitudeDelta: 5, longitudeDelta: 5)
    )
    
    var body: some View {
        Map(coordinateRegion: $region, annotationItems: viewModel.places) { place in
            MapAnnotation(coordinate: place.locationCoordinate) {
                NavigationLink(destination: LostPlaceDetailView(place: place)) {
                    Image(systemName: "mappin.circle.fill")
                        .font(.title2)
                        .foregroundColor(.red)
                }
            }
        }
    }
}

#Preview {
    MapOverviewView()
}
