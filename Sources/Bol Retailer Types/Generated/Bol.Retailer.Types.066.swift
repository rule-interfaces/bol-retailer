import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var resources: [Bol.Retailer.SubscriptionResponse.Resources]
        @Named("eventDestination")
        public var eventDestination: String
        @Named("subscriptionType")
        public var subscriptionType: Bol.Retailer.SubscriptionResponse.SubscriptionType
        public var enabled: Bool?
        public var identity: String?
        @Named("autoDisabledReason")
        public var autoDisabledReason: String?

        public init(
            id: String,
            resources: [Bol.Retailer.SubscriptionResponse.Resources],
            eventDestination: String,
            subscriptionType: Bol.Retailer.SubscriptionResponse.SubscriptionType,
            enabled: Bool? = nil,
            identity: String? = nil,
            autoDisabledReason: String? = nil
        ) {
            self.id = id
            self.resources = resources
            self.eventDestination = eventDestination
            self.subscriptionType = subscriptionType
            self.enabled = enabled
            self.identity = identity
            self.autoDisabledReason = autoDisabledReason
        }
    }
}

extension Bol.Retailer.SubscriptionResponse.Resources {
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

extension Bol.Retailer.SubscriptionResponse.SubscriptionType {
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

extension Bol.Retailer.SubscriptionResponse {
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

extension Bol.Retailer.SubscriptionResponse {
    public enum SubscriptionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case webhook
        case gcpPubsub
        case awsSqs
        case other(String)
    }
}
