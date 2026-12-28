public import Bol_Retailer_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: BolRetailerContracts.API.Retailer.Products.List.Request.CreateHeaders,
                _ request: BolRetailerContracts.API.Retailer.Products.List.Request.Create
            ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductListResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.List: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Products.List.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/products/list"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Header.record(BolRetailerContracts.API.Retailer.Products.List.Request.CreateHeaders.self)
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Products.List.Request.Create.self)
    }
}

extension BolRetailerContracts.API.Retailer.Products.List {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Products.List.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptLanguage: String?

        public init(acceptLanguage: String? = nil) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.List.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: BolRetailerContracts.API.Retailer.Products.List.Request.Create.CountryCode?
        @Named("searchTerm")
        public var searchTerm: String?
        @Named("categoryId")
        public var categoryId: String?
        @Named("filterRanges")
        public var filterRanges: [Bol.Retailer.ProductListFilterRange]?
        @Named("filterValues")
        public var filterValues: [Bol.Retailer.ProductListFilterValue]?
        public var sort: BolRetailerContracts.API.Retailer.Products.List.Request.Create.Sort?
        public var page: Int32?

        public init(
            countryCode: BolRetailerContracts.API.Retailer.Products.List.Request.Create.CountryCode? = nil,
            searchTerm: String? = nil,
            categoryId: String? = nil,
            filterRanges: [Bol.Retailer.ProductListFilterRange]? = nil,
            filterValues: [Bol.Retailer.ProductListFilterValue]? = nil,
            sort: BolRetailerContracts.API.Retailer.Products.List.Request.Create.Sort? = nil,
            page: Int32? = nil
        ) {
            self.countryCode = countryCode
            self.searchTerm = searchTerm
            self.categoryId = categoryId
            self.filterRanges = filterRanges
            self.filterValues = filterValues
            self.sort = sort
            self.page = page
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.List.Request.CreateHeaders {
    public static var names: [String] { ["Accept-Language"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptLanguage: values.acceptLanguage)
    }

    public var values: Values { .init(acceptLanguage: acceptLanguage) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BolRetailerContracts.API.Retailer.Products.List.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Language")
        public var acceptLanguage: String?

        public init(acceptLanguage: String? = nil) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.List.Request.Create.CountryCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NL": .nl
            case "BE": .be
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nl: "NL"
        case .be: "BE"
        case .other(let value): value
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.List.Request.Create.Sort {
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

extension BolRetailerContracts.API.Retailer.Products.List.Request.Create {
    public enum CountryCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case be
        case other(String)
    }
}

extension BolRetailerContracts.API.Retailer.Products.List.Request.Create {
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
