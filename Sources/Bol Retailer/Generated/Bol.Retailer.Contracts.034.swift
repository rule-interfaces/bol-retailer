public import Bol_Retailer_Types
public import Byte
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer.Replenishments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductLabels: ProductLabels.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Request.Create) async throws(Bol.Retailer.Failure) -> [Byte]
        }
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.ProductLabels: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/replenishments/product-labels"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+pdf"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Request.Create.self, type: "application", subtype: "vnd.retailer.v10+json")
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bol.Retailer.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.retailer.v10+pdf"), or: Bol.Retailer.Failure.refusal)
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.ProductLabels {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("labelFormat")
        public let labelFormat: BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Request.Create.LabelFormat
        public var products: [Bol.Retailer.ProductLabelsProduct]

        public init(products: [Bol.Retailer.ProductLabelsProduct]) {
            self.products = products
            self.labelFormat = .averyJ8159AveryJ8160Avery3474Dymo99012BrotherDk11208dZebraZPerform1000T
        }

        private init(labelFormat: BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Request.Create.LabelFormat, products: [Bol.Retailer.ProductLabelsProduct]) {
            self.labelFormat = labelFormat
            self.products = products
        }
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Request.Create.LabelFormat {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Request.Create {
    public enum LabelFormat: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case averyJ8159AveryJ8160Avery3474Dymo99012BrotherDk11208dZebraZPerform1000T = "AVERY_J8159, AVERY_J8160, AVERY_3474, DYMO_99012, BROTHER_DK11208D, ZEBRA_Z_PERFORM_1000T"
    }
}
