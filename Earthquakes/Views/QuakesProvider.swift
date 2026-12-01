//
//  QuakesProvider.swift
//  Earthquakes
//
//  Created by Daniel Prast on 26/11/26.
//

import Foundation
import Observation


@Observable
final class QuakesProvider {
    
    var quakes: [Quake] = []
    var locations: [QuakeLocation] = []
    
    let client: QuakeClient
    
    init(client: QuakeClient = QuakeClient()) {
        self.client = client
    }
    
    func fetchQuakes() async throws {
        let latestQuakes = try await client.quakes
        var quakeLocations: [QuakeLocation] = []
        
        try await withThrowingTaskGroup(of: QuakeLocation.self) { group in
            let counter = Counter()
            
            for quake in latestQuakes {
                group.addTask {
                    let location = try await self.client.quakeLocation(from: quake.detail)
                    await counter.increment()
                    return location
                }
            }
            
            while let location = try await group.next() {
                quakeLocations.append(location)
            }
            
            let currentCount = await counter.count
            assert(currentCount == quakeLocations.count)
        }
        
        self.locations = quakeLocations
        self.quakes = latestQuakes
        
        print("🚀 quakes: \(self.quakes.count)")
        print("🚀 quakeLocations: \(self.locations.count)")
    }
    
    func deleteQuakes(atOffsets offsets: IndexSet) {
        quakes.remove(atOffsets: offsets)
    }
}


actor Counter {
    var count: Int = 0
    
    func increment() {
        count += 1
    }
}
