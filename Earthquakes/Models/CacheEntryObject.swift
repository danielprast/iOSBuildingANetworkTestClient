//
//  CacheEntryObject.swift
//  Earthquakes
//
//  Created by Daniel Prast on 01/12/26.
//

import Foundation


final class CacheEntryObject {
    let entry: CacheEntry
    init(entry: CacheEntry) { self.entry = entry }
}


enum CacheEntry {
    case inProgress(Task<QuakeLocation, Error>)
    case ready(QuakeLocation)
}
