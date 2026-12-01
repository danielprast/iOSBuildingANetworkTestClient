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
    
    let client: QuakeClient
    
    init(client: QuakeClient = QuakeClient()) {
        self.client = client
    }
    
    func fetchQuakes() async throws {
        let latestQuakes = try await client.quakes
        self.quakes = latestQuakes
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
