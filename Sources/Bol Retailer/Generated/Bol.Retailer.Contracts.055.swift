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

extension BolRetailerContracts.API.Retailer.Content {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChunkRecommendations: ChunkRecommendations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BolRetailerContracts.API.Retailer.Content.ChunkRecommendations.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ChunkRecommendationsResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Content.ChunkRecommendations: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Content.ChunkRecommendations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/content/chunk-recommendations"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Content.ChunkRecommendations.Request.Create.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Content.ChunkRecommendations {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Content.ChunkRecommendations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("productContents")
        public var productContents: [Bol.Retailer.ChunkRecommendationsAttributes]

        public init(productContents: [Bol.Retailer.ChunkRecommendationsAttributes]) {
            self.productContents = productContents
        }
    }
}
