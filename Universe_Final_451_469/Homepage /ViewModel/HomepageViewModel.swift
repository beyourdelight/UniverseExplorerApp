//
//  HomepageViewModel.swift
//  Universe_Final_451_469
//
//  Created by Supaporn Khawsaart on 3/12/2567 BE.
//
import FirebaseFirestore
import Foundation

class HomepageViewModel {
    // MARK: - Properties
    private let db = Firestore.firestore()
    private(set) var mostViewedPlanets: [Planet] = []
    private(set) var nearbyPlanets: [Planet] = []
    private(set) var latestPlanets: [Planet] = []
    //เป็นอาร์เรย์ของ Planet ที่เก็บข้อมูลที่ดึงมาจาก Firestore

    // Closure to notify the ViewController about updates
    var onDataUpdate: (() -> Void)?

    // MARK: - Public Methods
    func fetchData() {
        fetchCollectionData(collectionName: "HomepageMostview") { [weak self] planets in
            self?.mostViewedPlanets = planets
            self?.onDataUpdate?() // Notify ViewController
        }
        
        fetchCollectionData(collectionName: "HomepageNearby") { [weak self] planets in
            self?.nearbyPlanets = planets
            self?.onDataUpdate?() // Notify ViewController
        }
        
        fetchCollectionData(collectionName: "HomepageLatest") { [weak self] planets in
            self?.latestPlanets = planets
            self?.onDataUpdate?() // Notify ViewController
        }
    }

    // MARK: - Private Methods
    private func fetchCollectionData(collectionName: String, completion: @escaping ([Planet]) -> Void) {
        db.collection(collectionName).getDocuments { snapshot, error in
            guard let documents = snapshot?.documents, error == nil else {
//                print("Error fetching data for \(collectionName): \(error?.localizedDescription ?? \"Unknown error\")")
                completion([]) // Return an empty array on error
                return
            }
            
            let planets = documents.compactMap { Planet(from: $0.data()) }
            completion(planets)
        }
    }
}
