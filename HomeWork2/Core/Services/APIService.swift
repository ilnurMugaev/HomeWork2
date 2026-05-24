//
//  APIService.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import Foundation

struct ArticlesPage {
    let articles: [Article]
    let next: Page?
}

struct APIService {
    static let shared = APIService()
    
    private let baseURL = "https://api.spaceflightnewsapi.net/v4"
    
    func fetch(rubric: Rubric, page: Page) async throws -> ArticlesPage {
        var components = URLComponents(string: "\(baseURL)/\(rubric.endpoint)/")
        components?.queryItems = [
            URLQueryItem(name: "limit", value: "\(page.limit)"),
            URLQueryItem(name: "offset", value: "\(page.offset)"),
        ]
        guard let url = components?.url else {
            throw APIError.badURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let http = response as? HTTPURLResponse, 200..<300 ~= http.statusCode else {
            throw APIError.badResponse
        }
        
        let decoded = try JSONDecoder().decode(ArticleListResponse.self, from: data)
        return ArticlesPage(articles: decoded.results, next: Self.parsePage(from: decoded.next))
    }
    
    private static func parsePage(from next: String?) -> Page? {
        guard let next else { return nil }
        let components = URLComponents(string: next)
        let limitStr = components?.queryItems?.first(where: { $0.name == "limit" })?.value
        let offsetStr = components?.queryItems?.first(where: { $0.name == "offset" })?.value
        guard
            let limitStr, let limit = Int(limitStr),
            let offsetStr, let offset = Int(offsetStr)
        else {
            return nil
        }
        return Page(limit: limit, offset: offset)
    }
}

private enum APIError: Error {
    case badURL
    case badResponse
}

private struct ArticleListResponse: Decodable {
    let next: String?
    let results: [Article]
}
