//
//  MapOverviewView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI
import MapKit

//struct MapOverviewView: View {
//    @EnvironmentObject var viewModel: LostPlacesViewModel
//    @State private var region = MKCoordinateRegion(
//        center: CLLocationCoordinate2D(latitude: 51.1657, longitude: 10.4515),
//        span: MKCoordinateSpan(latitudeDelta: 5, longitudeDelta: 5)
//    )
//    @State private var searchText: String = ""
//    
//    private var filteredPlaces: [LostPlace] {
//        if searchText.isEmpty {
//            return viewModel.places
//        } else {
//            return viewModel.places.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
//        }
//    }
//    
//    var body: some View {
//        VStack(spacing: 0) {
//            HStack {
//                Image(systemName: "magnifyingglass")
//                TextField("Suchen...", text: $searchText)
//                    .textFieldStyle(RoundedBorderTextFieldStyle())
//            }
//            .padding(8)
//            
//            ZStack {
//                Map(coordinateRegion: $region, annotationItems: filteredPlaces) { place in
//                    MapAnnotation(coordinate: place.locationCoordinate) {
//                        NavigationLink(destination: LostPlaceDetailView(place: place)) {
//                            Image(systemName: "mappin.circle.fill")
//                                .font(.title2)
//                                .foregroundColor(.red)
//                        }
//                    }
//                }
//                .edgesIgnoringSafeArea(.all)
//                
//                
//                VStack {
//                    Spacer()
//                    HStack {
//                        Spacer()
//                        VStack(spacing: 8) {
//                            Button(action: {
//                                region.span.latitudeDelta /= 2
//                                region.span.longitudeDelta /= 2
//                            }) {
//                                Image(systemName: "plus.circle.fill")
//                                    .font(.largeTitle)
//                                    .padding(4)
//                                    .background(Color.white.opacity(0.7))
//                                    .clipShape(Circle())
//                            }
//                            Button(action: {
//                                region.span.latitudeDelta *= 2
//                                region.span.longitudeDelta *= 2
//                            }) {
//                                Image(systemName: "minus.circle.fill")
//                                    .font(.largeTitle)
//                                    .padding(4)
//                                    .background(Color.white.opacity(0.7))
//                                    .clipShape(Circle())
//                            }
//                        }
//                        .padding()
//                    }
//                }
//            }
//        }
//    }
//}
//
//#Preview {
//    MapOverviewView()
//        .environmentObject(LostPlacesViewModel())
//}
