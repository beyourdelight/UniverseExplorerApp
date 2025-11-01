//
//  Planet.swift
//  Universe_Final_451_469
//
//  Created by Supaporn Khawsaart on 3/12/2567 BE.
//

import Foundation


struct HomepageButtonDetails {
    let link: String

    // Initialize a HomepageButtonDetails from Firestore data
    init(from data: [String: Any]) {
        self.link = data["Link"] as? String ?? "N/A"
    }
}
struct Planet {
    let details: String
    let distanceFromEarth: String
    let orbit: String
    let temperature: String
    let name:String
    let image:String
    let link:String
    
    // Initialize a Planet from Firestore data
    init(from data: [String: Any]) {
        self.name = data["Name"] as? String ?? "N/A"
        self.details = data["Details"] as? String ?? "N/A"
        self.distanceFromEarth = data["Distance from Earth"] as? String ?? "N/A"
        self.orbit = data["Orbit"] as? String ?? "N/A"
        self.temperature = data["Temperature"] as? String ?? "N/A"
        self.image = data["Image"] as? String ?? "N/A"
        self.link = data["Link"] as? String ?? "N/A"
    }
}
