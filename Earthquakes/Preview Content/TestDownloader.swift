//
//  TestDownloader.swift
//  Earthquakes
//
//  Created by Daniel Prast on 25/11/26.
//

import Foundation


final class TestDownloader: HTTPDataDownloader {
    
    init() {}
    
    func httpData(from: URL) async throws -> Data {
        try await Task.sleep(for: .milliseconds(.random(in: 100...500)))
        return testQuakesData
    }
    
}
