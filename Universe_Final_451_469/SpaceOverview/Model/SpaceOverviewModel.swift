//
//  SpaceOverviewModel.swift
//  Universe_Final_451_469
//
//  Created by Chutikarn R. on 6/12/2567 BE.
//

import Foundation

struct PlanetDetails {
    let name: String
    let details: String
    let orbit: String
    let image: String
    let temparature: String
    let distanceFromEarth: String
    let link: String
    
    init?(from data: [String: Any]) {
        guard let name = data["Name"] as? String,
              let details = data["Details"] as? String,
              let orbit = data["Orbit"] as? String,
              let image = data["Image"] as? String,
              let temperature = data["Temperature"] as? String,
              let distanceFromEarth = data["Distance from Earth"] as? String,
              let link = data["Link"] as? String
                
                
            else {
                print("Error: Missing required data")
                return nil
        }
        self.name = name
        self.details = details
        self.orbit = orbit
        self.image = image
        self.temparature = temperature
        self.distanceFromEarth = distanceFromEarth
        self.link = link 
    }
}
