//
//  HomeResponse.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

struct HomeResponse: Codable, Hashable {
    let sections: [Section]?
    let pagination: Pagination?
}
