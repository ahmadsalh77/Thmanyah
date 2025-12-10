//
//  ThmanyahAPI.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

enum ThmanyahAPI: Endpoint {
    case home(page: Int = 1)
    case search(query: String)

    var baseURL: String {
        switch self {
        case .home:
            return "https://api-v2-b2sit6oh3a-uc.a.run.app"
        case .search:
            return "https://mock.apidog.com/m1/735111-711675-default"
        }
    }

    var path: String {
        switch self {
        case .home:
            return "/home_sections"
        case .search:
            return "/search"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .home, .search:
            return .get
        }
    }

    var queryParameters: [String: String]? {
        switch self {
        case .home(let page):
            return page > 1 ? ["page": "\(page)"] : nil
        case .search(let query):
            return ["q": query]
        }
    }
}
