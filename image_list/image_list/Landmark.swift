//
//  Landmark.swift
//  image_list
//
//  Created by ddukk17 on 11.08.25.
//

import SwiftUI
import CoreLocation
import MapKit

struct Landmark: Codable, Identifiable {
    var id: Int
    var name: String
    var category: String
    var city: String
    var state: String
    var description: String
    var isFavorite: Bool
    var isFeatured: Bool
    
    // Step 5: Private image name from JSON
    private var imageName: String
    
    // Public computed property to get Image from asset catalog
    var image: Image {
        Image(imageName)
    }
    
    // Step 6: Private coordinates struct from JSON
    private var coordinates: Coordinates
    
    // Step 7: Public computed property to get CLLocationCoordinate2D (used by MapKit)
    var locationCoordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: coordinates.latitude, longitude: coordinates.longitude)
    }
    
    // Nested Coordinates struct matching JSON structure
    struct Coordinates: Codable {
        var latitude: Double
        var longitude: Double
    }
}


    struct Coordinates: Hashable, Codable {
        var latitude: Double
        var longitude: Double
    }

