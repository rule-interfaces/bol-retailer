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

extension BolRetailerContracts.API.Retailer.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WithRemovalToken: WithRemovalToken.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.SubscriptionCreateResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/subscriptions/with-removal-token"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.subscriptions.v11+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request.Create.self, type: "application", subtype: "vnd.subscriptions.v11+json")
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var resources: [BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request.Create.Resources]
        @Named("eventDestination")
        public var eventDestination: String
        @Named("subscriptionType")
        public var subscriptionType: BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request.Create.SubscriptionType
        public var enabled: Bool?
        public var identity: String?

        public init(
            resources: [BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request.Create.Resources],
            eventDestination: String,
            subscriptionType: BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request.Create.SubscriptionType,
            enabled: Bool? = nil,
            identity: String? = nil
        ) {
            self.resources = resources
            self.eventDestination = eventDestination
            self.subscriptionType = subscriptionType
            self.enabled = enabled
            self.identity = identity
        }
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request.Create.Resources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TEST": .test
            case "PROCESS_STATUS": .processStatus
            case "SHIPMENT": .shipment
            case "PRICE_STAR_BOUNDARY": .priceStarBoundary
            case "COMPETING_OFFER": .competingOffer
            case "OFFER_FOR_SALE": .offerForSale
            case "OFFER_NOT_FOR_SALE": .offerNotForSale
            case "ORDER": .order
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .test: "TEST"
        case .processStatus: "PROCESS_STATUS"
        case .shipment: "SHIPMENT"
        case .priceStarBoundary: "PRICE_STAR_BOUNDARY"
        case .competingOffer: "COMPETING_OFFER"
        case .offerForSale: "OFFER_FOR_SALE"
        case .offerNotForSale: "OFFER_NOT_FOR_SALE"
        case .order: "ORDER"
        case .other(let value): value
        }
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request.Create.SubscriptionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WEBHOOK": .webhook
            case "GCP_PUBSUB": .gcpPubsub
            case "AWS_SQS": .awsSqs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .webhook: "WEBHOOK"
        case .gcpPubsub: "GCP_PUBSUB"
        case .awsSqs: "AWS_SQS"
        case .other(let value): value
        }
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request.Create {
    public enum Resources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case test
        case processStatus
        case shipment
        case priceStarBoundary
        case competingOffer
        case offerForSale
        case offerNotForSale
        case order
        case other(String)
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request.Create {
    public enum SubscriptionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case webhook
        case gcpPubsub
        case awsSqs
        case other(String)
    }
}
