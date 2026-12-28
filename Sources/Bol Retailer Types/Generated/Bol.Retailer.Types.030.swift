public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductListResponse: Hashable, Sendable, JSON.Coded {
        public var products: [Bol.Retailer.ProductListProduct]
        public var sort: Bol.Retailer.ProductListResponse.Sort

        public init(products: [Bol.Retailer.ProductListProduct], sort: Bol.Retailer.ProductListResponse.Sort) {
            self.products = products
            self.sort = sort
        }
    }
}

extension Bol.Retailer.ProductListResponse.Sort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RELEVANCE": .relevance
            case "POPULARITY": .popularity
            case "PRICE_ASC": .priceAsc
            case "PRICE_DESC": .priceDesc
            case "RELEASE_DATE": .releaseDate
            case "RATING": .rating
            case "WISHLIST": .wishlist
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .relevance: "RELEVANCE"
        case .popularity: "POPULARITY"
        case .priceAsc: "PRICE_ASC"
        case .priceDesc: "PRICE_DESC"
        case .releaseDate: "RELEASE_DATE"
        case .rating: "RATING"
        case .wishlist: "WISHLIST"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.ProductListResponse {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case relevance
        case popularity
        case priceAsc
        case priceDesc
        case releaseDate
        case rating
        case wishlist
        case other(String)
    }
}
