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

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var signatureKeys: BolRetailerContracts.API.Retailer.Subscriptions.SignatureKeys { get }
            var test: BolRetailerContracts.API.Retailer.Subscriptions.Test { get }
            var withRemovalToken: BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken { get }
            var cleanup: BolRetailerContracts.API.Retailer.Subscriptions.Cleanup { get }
            func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.SubscriptionsResponse
            func create(_ request: BolRetailerContracts.API.Retailer.Subscriptions.Request.Create) async throws(Bol.Retailer.Failure) -> JSON
            func get(subscriptionId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.SubscriptionResponse
            func replace(subscriptionId: String, _ request: BolRetailerContracts.API.Retailer.Subscriptions.Request.Replace) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
            func update(subscriptionId: String, _ request: BolRetailerContracts.API.Retailer.Subscriptions.Request.Update) async throws(Bol.Retailer.Failure) -> JSON
            func delete(subscriptionId: String) async throws(Bol.Retailer.Failure) -> JSON
        }
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/subscriptions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.subscriptions.v11+json"))
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/subscriptions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.subscriptions.v11+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Subscriptions.Request.Create.self, type: "application", subtype: "vnd.subscriptions.v11+json")
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.GetSubscriptionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("retailer/subscriptions/signature-keys")
        "retailer/subscriptions"
        \.subscriptionId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.subscriptions.v11+json"))
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "retailer/subscriptions"
        \.subscriptionId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Subscriptions.Request.Replace.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "retailer/subscriptions"
        \.subscriptionId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.subscriptions.v11+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Subscriptions.Request.Update.self, type: "application", subtype: "vnd.subscriptions.v11+json")
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "retailer/subscriptions"
        \.subscriptionId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.subscriptions.v11+json"))
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var resources: [BolRetailerContracts.API.Retailer.Subscriptions.Request.Create.Resources]
        @Named("eventDestination")
        public var eventDestination: String
        @Named("subscriptionType")
        public var subscriptionType: BolRetailerContracts.API.Retailer.Subscriptions.Request.Create.SubscriptionType
        public var enabled: Bool?
        public var identity: String?

        public init(
            resources: [BolRetailerContracts.API.Retailer.Subscriptions.Request.Create.Resources],
            eventDestination: String,
            subscriptionType: BolRetailerContracts.API.Retailer.Subscriptions.Request.Create.SubscriptionType,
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

extension BolRetailerContracts.API.Retailer.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var resources: [BolRetailerContracts.API.Retailer.Subscriptions.Request.Replace.Resources]
        public var url: String
        @Named("subscriptionType")
        public var subscriptionType: BolRetailerContracts.API.Retailer.Subscriptions.Request.Replace.SubscriptionType
        public var enabled: Bool?
        public var identity: String?

        public init(
            resources: [BolRetailerContracts.API.Retailer.Subscriptions.Request.Replace.Resources],
            url: String,
            subscriptionType: BolRetailerContracts.API.Retailer.Subscriptions.Request.Replace.SubscriptionType,
            enabled: Bool? = nil,
            identity: String? = nil
        ) {
            self.resources = resources
            self.url = url
            self.subscriptionType = subscriptionType
            self.enabled = enabled
            self.identity = identity
        }
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var resources: [BolRetailerContracts.API.Retailer.Subscriptions.Request.Update.Resources]?
        @Named("eventDestination")
        public var eventDestination: String?
        @Named("subscriptionType")
        public var subscriptionType: BolRetailerContracts.API.Retailer.Subscriptions.Request.Update.SubscriptionType?
        public var enabled: Bool?
        public var identity: String?

        public init(
            resources: [BolRetailerContracts.API.Retailer.Subscriptions.Request.Update.Resources]? = nil,
            eventDestination: String? = nil,
            subscriptionType: BolRetailerContracts.API.Retailer.Subscriptions.Request.Update.SubscriptionType? = nil,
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

extension BolRetailerContracts.API.Retailer.Subscriptions.Request.Create.Resources {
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

extension BolRetailerContracts.API.Retailer.Subscriptions.Request.Create.SubscriptionType {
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

extension BolRetailerContracts.API.Retailer.Subscriptions.Request.Create {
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

extension BolRetailerContracts.API.Retailer.Subscriptions.Request.Create {
    public enum SubscriptionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case webhook
        case gcpPubsub
        case awsSqs
        case other(String)
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.Request.Replace.Resources {
    public init(rawValue: String) {
        self =
            switch rawValue {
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

extension BolRetailerContracts.API.Retailer.Subscriptions.Request.Replace.SubscriptionType {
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

extension BolRetailerContracts.API.Retailer.Subscriptions.Request.Replace {
    public enum Resources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension BolRetailerContracts.API.Retailer.Subscriptions.Request.Replace {
    public enum SubscriptionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case webhook
        case gcpPubsub
        case awsSqs
        case other(String)
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.Request.Update.Resources {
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

extension BolRetailerContracts.API.Retailer.Subscriptions.Request.Update.SubscriptionType {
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

extension BolRetailerContracts.API.Retailer.Subscriptions.Request.Update {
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

extension BolRetailerContracts.API.Retailer.Subscriptions.Request.Update {
    public enum SubscriptionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case webhook
        case gcpPubsub
        case awsSqs
        case other(String)
    }
}
