public import Bol_Retailer_Types
public import Coder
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
    public struct PriceStarBoundaries: PriceStarBoundaries.Interface, Sendable {
        public protocol Interface {
            func get(ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>) async throws(Bol.Retailer.Failure) -> Bol.Retailer.PriceStarBoundaries
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.PriceStarBoundaries: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Products.PriceStarBoundaries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/products"
        HTTP.Segment.form(Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>.self)
        "price-star-boundaries"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
    }
}
