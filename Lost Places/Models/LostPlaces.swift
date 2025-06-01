//
//  LostPlaces.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import Foundation
import CoreLocation


struct LostPlaces: Identifiable, Codable, Hashable {
    let id: String = UUID().uuidString
    let name: String
    let description: String
   // let imageName: String?
    let latitude: Double
    let longitude: Double
   // var imageUrl: String?
    var userImages: [String] = []

//    var locationCoordinate: CLLocationCoordinate2D {
//        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
//        
//    }
}
