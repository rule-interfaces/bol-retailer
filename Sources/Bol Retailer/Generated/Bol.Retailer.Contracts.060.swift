public import Bol_Retailer_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Promotions: Promotions.Interface, Sendable {
        public protocol Interface {
            var products: BolRetailerContracts.API.Retailer.Promotions.Products { get }
            func get(_ query: BolRetailerContracts.API.Retailer.Promotions.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.Promotions
            func get(promotionId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.Promotion
        }
    }
}

extension BolRetailerContracts.API.Retailer.Promotions: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Promotions.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/promotions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Promotions.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Promotions.GetPromotionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/promotions"
        \.promotionId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
    }
}

extension BolRetailerContracts.API.Retailer.Promotions {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Promotions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("promotion-type")
        public var promotionType: BolRetailerContracts.API.Retailer.Promotions.Request.GetQuery.PromotionType
        public var page: Int32?

        public init(promotionType: BolRetailerContracts.API.Retailer.Promotions.Request.GetQuery.PromotionType, page: Int32? = nil) {
            self.promotionType = promotionType
            self.page = page
        }
    }
}

extension BolRetailerContracts.API.Retailer.Promotions.Request.GetQuery.PromotionType {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Promotions.Request.GetQuery {
    public enum PromotionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case awareness = "AWARENESS"
        case priceOff = "PRICE_OFF"
    }
}
