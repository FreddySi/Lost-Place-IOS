//
//  FirestoreUser.swift
//  Lost Places
//
//  Created by Frederik Simons on 02.05.25.
//

import Foundation

struct FirestoreUser: Codable {
    let userId: String
    let email: String
    let username: String
    let registrationDate: Date
    let shouldReceiveNewsletter: Bool
    
    var lostPlaces: [LostPlaces] = []
}
