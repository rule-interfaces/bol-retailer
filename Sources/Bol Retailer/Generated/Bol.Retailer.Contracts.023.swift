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
import JSON

extension BolRetailerContracts.API.Retailer.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ListFilters: ListFilters.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: BolRetailerContracts.API.Retailer.Products.ListFilters.Request.GetQuery,
                _ headers: BolRetailerContracts.API.Retailer.Products.ListFilters.Request.GetHeaders
            ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductListFiltersResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.ListFilters: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Products.ListFilters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/products/list-filters"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Products.ListFilters.Request.GetQuery.self)
        HTTP.Header.record(BolRetailerContracts.API.Retailer.Products.ListFilters.Request.GetHeaders.self)
    }
}

extension BolRetailerContracts.API.Retailer.Products.ListFilters {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Products.ListFilters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("productListFiltersRequest")
        public var productListFiltersRequest: Bol.Retailer.ProductListFiltersRequestForm
        @Named("country-code")
        public var countryCode: String?
        @Named("search-term")
        public var searchTerm: String?
        @Named("category-id")
        public var categoryId: String?

        public init(productListFiltersRequest: Bol.Retailer.ProductListFiltersRequestForm, countryCode: String? = nil, searchTerm: String? = nil, categoryId: String? = nil) {
            self.productListFiltersRequest = productListFiltersRequest
            self.countryCode = countryCode
            self.searchTerm = searchTerm
            self.categoryId = categoryId
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.ListFilters.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptLanguage: String?

        public init(acceptLanguage: String? = nil) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.ListFilters.Request.GetHeaders {
    public static var names: [String] { ["Accept-Language"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptLanguage: values.acceptLanguage)
    }

    public var values: Values { .init(acceptLanguage: acceptLanguage) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BolRetailerContracts.API.Retailer.Products.ListFilters.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Language")
        public var acceptLanguage: String?

        public init(acceptLanguage: String? = nil) {
            self.acceptLanguage = acceptLanguage
        }
    }
}
