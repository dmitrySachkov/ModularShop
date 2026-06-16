//
//  MockNetworkService.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 16.06.2026.
//

import Foundation

/// In-memory mock implementation of `NetworkServiceProtocol`.
///
/// Returns hardcoded responses for demo purposes — no real network calls are made.
/// To use a real backend, implement another `NetworkServiceProtocol` conformance
/// (e.g. `NetworkManager`) and inject it in `AppAssembly` instead of this mock.
final class MockNetworkService: NetworkServiceProtocol {

    // MARK: - NetworkServiceProtocol

    func request<T: Decodable>(
        _ endpoint: Endpoint,
        useCache: Bool,
        cacheTTL: TimeInterval,
        type: T.Type
    ) async throws -> T {
        // Simulate network latency
        try? await Task.sleep(nanoseconds: 300_000_000)

        let data = try mockData(for: endpoint)

        let decoder = JSONDecoder()
        // Fixtures use camelCase directly — no snake_case conversion.
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode(T.self, from: data)
    }

    func requestWithRetry<T: Decodable>(
        _ endpoint: Endpoint,
        type: T.Type,
        maxRetries: Int,
        useCache: Bool
    ) async throws -> T {
        // Mock service doesn't fail randomly, so retry is a passthrough.
        try await request(endpoint, useCache: useCache, cacheTTL: 300, type: type)
    }

    func clearCache() async { /* no-op for mock */ }
    func clearExpiredCache() async { /* no-op for mock */ }

    // MARK: - Routing

    private func mockData(for endpoint: Endpoint) throws -> Data {
        switch (endpoint.method, endpoint.path) {
        case (.POST, "/auth/session"):
            return Self.sessionResponse

        case (.GET, "/auth/session"),
             (.POST, "/auth/login"):
            return Self.memberResponse

        case (.DELETE, "/auth/session"),
             (.POST, "/auth/logout"):
            return Self.successResponse

        case (.GET, "/catalog/sections"):
            return Self.catalogSectionsResponse

        case (.GET, let path) where path.hasPrefix("/catalog/sections/"):
            let key = String(path.dropFirst("/catalog/sections/".count))
            return Self.productsResponse(for: key)

        default:
            throw NetworkError.unknownError(
                message: "Mock endpoint not implemented: \(endpoint.method.rawValue) \(endpoint.path)"
            )
        }
    }

    // MARK: - Auth Fixtures

    private static let sessionResponse = """
    {
      "success": true,
      "data": {
        "tokenType": "Bearer",
        "expiresIn": 3600,
        "accessToken": "mock_access_token_for_demo"
      }
    }
    """.data(using: .utf8)!

    private static let memberResponse = """
    {
      "success": true,
      "data": {
        "country": "US",
        "language": "en",
        "isGlobalDelivery": true,
        "member": {
          "id": 1,
          "surname": "Demo",
          "name": "User",
          "avatar": null,
          "patronymic": null,
          "position": "Customer"
        }
      }
    }
    """.data(using: .utf8)!

    private static let successResponse = """
    { "success": true, "data": null }
    """.data(using: .utf8)!

    // MARK: - Catalog Tree
    //
    //   Supplements (id: 1, code: "supplements")
    //     ├── Vitamins        (id: 11, code: "vitamins")
    //     ├── Minerals        (id: 12, code: "minerals")
    //     └── Omega & Oils    (id: 13, code: "omega-oils")
    //   Cosmetics   (id: 2, code: "cosmetics")
    //     ├── Skincare        (id: 21, code: "skincare")
    //     └── Serums          (id: 22, code: "serums")
    //   Wellness    (id: 3, code: "wellness")
    //     ├── Antioxidants    (id: 31, code: "antioxidants")
    //     └── Beauty from W…  (id: 32, code: "beauty-from-within")

    private static let catalogSectionsResponse = """
    {
      "success": true,
      "data": [
        { "id": 1,  "code": "supplements",        "name": "Supplements",         "parent": 0, "picture": "https://picsum.photos/seed/supplements/200" },
        { "id": 2,  "code": "cosmetics",          "name": "Cosmetics",           "parent": 0, "picture": "https://picsum.photos/seed/cosmetics/200" },
        { "id": 3,  "code": "wellness",           "name": "Wellness",            "parent": 0, "picture": "https://picsum.photos/seed/wellness/200" },

        { "id": 11, "code": "vitamins",           "name": "Vitamins",            "parent": 1, "picture": "https://picsum.photos/seed/vitamins/200" },
        { "id": 12, "code": "minerals",           "name": "Minerals",            "parent": 1, "picture": "https://picsum.photos/seed/minerals/200" },
        { "id": 13, "code": "omega-oils",         "name": "Omega & Oils",        "parent": 1, "picture": "https://picsum.photos/seed/omega/200" },

        { "id": 21, "code": "skincare",           "name": "Skincare",            "parent": 2, "picture": "https://picsum.photos/seed/skincare/200" },
        { "id": 22, "code": "serums",             "name": "Serums",              "parent": 2, "picture": "https://picsum.photos/seed/serums/200" },

        { "id": 31, "code": "antioxidants",       "name": "Antioxidants",        "parent": 3, "picture": "https://picsum.photos/seed/antioxidants/200" },
        { "id": 32, "code": "beauty-from-within", "name": "Beauty from Within",  "parent": 3, "picture": "https://picsum.photos/seed/beauty/200" }
      ]
    }
    """.data(using: .utf8)!

    // MARK: - Catalog Products

    /// Maps section identifier (either numeric id like "1"/"11" or code like
    /// "supplements"/"vitamins") to the top-level group products.
    /// In real production each subsection would have its own product list;
    /// for a demo we reuse the parent's set so the UI is always populated.
    private static let codeToGroup: [String: ProductGroup] = [
        // Supplements
        "1": .supplements, "11": .supplements, "12": .supplements, "13": .supplements,
        "supplements": .supplements, "vitamins": .supplements,
        "minerals": .supplements, "omega-oils": .supplements,

        // Cosmetics
        "2": .cosmetics, "21": .cosmetics, "22": .cosmetics,
        "cosmetics": .cosmetics, "skincare": .cosmetics, "serums": .cosmetics,

        // Wellness
        "3": .wellness, "31": .wellness, "32": .wellness,
        "wellness": .wellness, "antioxidants": .wellness,
        "beauty-from-within": .wellness
    ]

    private enum ProductGroup {
        case supplements, cosmetics, wellness

        var sectionName: String {
            switch self {
            case .supplements: return "Supplements"
            case .cosmetics:   return "Cosmetics"
            case .wellness:    return "Wellness"
            }
        }

        var productsJSON: String {
            switch self {
            case .supplements: return supplementsProducts
            case .cosmetics:   return cosmeticsProducts
            case .wellness:    return wellnessProducts
            }
        }
    }

    private static func productsResponse(for key: String) -> Data {
        let group = codeToGroup[key]
        let sectionName = group?.sectionName ?? "Sample section"
        let productsJSON = group?.productsJSON ?? "[]"

        let json = """
        {
          "success": true,
          "data": {
            "name": "\(sectionName)",
            "products": \(productsJSON)
          }
        }
        """
        return json.data(using: .utf8)!
    }

    private static let supplementsProducts = """
    [
      {
        "code": 1001,
        "name": "Omega-3 Capsules",
        "breadCrumbs": "Supplements / Omega & Oils",
        "previewPicture": "https://picsum.photos/seed/omega3/400",
        "detailPictures": ["https://picsum.photos/seed/omega3-detail/600"],
        "clubAmount": 19.99,
        "originalAmount": 24.99,
        "retailAmount": 29.99,
        "currency": "USD",
        "isAvailable": true,
        "bonuses": 2.0,
        "badges": [],
        "isFavorite": false
      },
      {
        "code": 1002,
        "name": "Vitamin C Complex",
        "breadCrumbs": "Supplements / Vitamins",
        "previewPicture": "https://picsum.photos/seed/vitc/400",
        "detailPictures": null,
        "clubAmount": 14.50,
        "originalAmount": null,
        "retailAmount": 18.00,
        "currency": "USD",
        "isAvailable": true,
        "bonuses": 1.5,
        "badges": [],
        "isFavorite": true
      },
      {
        "code": 1003,
        "name": "Magnesium Glycinate",
        "breadCrumbs": "Supplements / Minerals",
        "previewPicture": "https://picsum.photos/seed/magnesium/400",
        "detailPictures": null,
        "clubAmount": 22.00,
        "originalAmount": 26.00,
        "retailAmount": 30.00,
        "currency": "USD",
        "isAvailable": true,
        "bonuses": 2.5,
        "badges": [],
        "isFavorite": false
      }
    ]
    """

    private static let cosmeticsProducts = """
    [
      {
        "code": 2001,
        "name": "Hydrating Face Cream",
        "breadCrumbs": "Cosmetics / Skincare",
        "previewPicture": "https://picsum.photos/seed/facecream/400",
        "detailPictures": null,
        "clubAmount": 34.00,
        "originalAmount": null,
        "retailAmount": 42.00,
        "currency": "USD",
        "isAvailable": true,
        "bonuses": 3.5,
        "badges": [],
        "isFavorite": false
      },
      {
        "code": 2002,
        "name": "Vitamin E Serum",
        "breadCrumbs": "Cosmetics / Serums",
        "previewPicture": "https://picsum.photos/seed/serum/400",
        "detailPictures": null,
        "clubAmount": 28.50,
        "originalAmount": 35.00,
        "retailAmount": 40.00,
        "currency": "USD",
        "isAvailable": false,
        "bonuses": 3.0,
        "badges": [],
        "isFavorite": false
      }
    ]
    """

    private static let wellnessProducts = """
    [
      {
        "code": 3001,
        "name": "Green Tea Extract",
        "breadCrumbs": "Wellness / Antioxidants",
        "previewPicture": "https://picsum.photos/seed/greentea/400",
        "detailPictures": null,
        "clubAmount": 17.00,
        "originalAmount": null,
        "retailAmount": 21.00,
        "currency": "USD",
        "isAvailable": true,
        "bonuses": 1.8,
        "badges": [],
        "isFavorite": false
      },
      {
        "code": 3002,
        "name": "Collagen Peptides Powder",
        "breadCrumbs": "Wellness / Beauty from Within",
        "previewPicture": "https://picsum.photos/seed/collagen/400",
        "detailPictures": null,
        "clubAmount": 39.00,
        "originalAmount": 45.00,
        "retailAmount": 52.00,
        "currency": "USD",
        "isAvailable": true,
        "bonuses": 4.0,
        "badges": [],
        "isFavorite": true
      }
    ]
    """
}
