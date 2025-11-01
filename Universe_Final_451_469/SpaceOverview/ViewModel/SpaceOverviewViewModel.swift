//
//  SpaceOverviewViewModel.swift
//  Universe_Final_451_469
//
//  Created by Chutikarn R. on 6/12/2567 BE.
//

import Foundation

class SpaceOverviewViewModel {
    // MARK: - Properties
    private let planet: Planet

    // Computed properties to expose data to the View
    var name: String {
        return planet.name
    }

    var description: String {
        return planet.details
    }

    var orbit: String {
        return planet.orbit
    }

    var imageURL: URL? {
        return URL(string: planet.image)
    }
    var distanceFromEarth: String{
        return planet.distanceFromEarth
    }
    var temperature: String{
        return planet.temperature
    }
    var link: String{
        return planet.link
    }
    
    
    // MARK: - Initializer
    init(planet: Planet) {
        self.planet = planet
    }
}

