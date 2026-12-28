public import Bol_Retailer_Types
public import Coder
public import Form
public import Form_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_Form
import GS1_General_Specifications_Standard_JSON
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolRetailerContracts.API.Retailer.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            func get(
                ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
                _ query: BolRetailerContracts.API.Retailer.Products.Assets.Request.GetQuery
            ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductAssetsResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.Assets: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Products.Assets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/products"
        HTTP.Segment.form(Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>.self)
        "assets"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Products.Assets.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Products.Assets {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Products.Assets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var usage: String?

        public init(usage: String? = nil) {
            self.usage = usage
        }
    }
}
