public import Bol_Retailer_Types
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer.Offers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Price: Price.Interface, Sendable {
        public protocol Interface {
            func replace(offerId: String, _ request: BolRetailerContracts.API.Retailer.Offers.Price.Request.Replace) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Price: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Offers.Price.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "retailer/offers"
        \.offerId
        "price"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Offers.Price.Request.Replace.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Price {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Offers.Price.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var pricing: BolRetailerContracts.API.Retailer.Offers.Price.Request.Replace.Pricing?

        public init(pricing: BolRetailerContracts.API.Retailer.Offers.Price.Request.Replace.Pricing? = nil) {
            self.pricing = pricing
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Price.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pricing: Hashable, Sendable, JSON.Coded {
        @Named("bundlePrices")
        public var bundlePrices: [Bol.Retailer.BundlePrice]

        public init(bundlePrices: [Bol.Retailer.BundlePrice]) {
            self.bundlePrices = bundlePrices
        }
    }
}
