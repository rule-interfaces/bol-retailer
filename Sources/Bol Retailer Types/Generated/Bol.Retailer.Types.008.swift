import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fulfilment: Hashable, Sendable, JSON.Coded {
        public var method: Bol.Retailer.Fulfilment.Method
        public var schedule: Bol.Retailer.Fulfilment.Schedule?
        @Named("profileId")
        public var profileId: String?
        @Named("deliveryPromise")
        public var deliveryPromise: Bol.Retailer.Fulfilment.DeliveryPromise?

        public init(
            method: Bol.Retailer.Fulfilment.Method,
            schedule: Bol.Retailer.Fulfilment.Schedule? = nil,
            profileId: String? = nil,
            deliveryPromise: Bol.Retailer.Fulfilment.DeliveryPromise? = nil
        ) {
            self.method = method
            self.schedule = schedule
            self.profileId = profileId
            self.deliveryPromise = deliveryPromise
        }
    }
}

extension Bol.Retailer.Fulfilment.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FBR": .fbr
            case "FBB": .fbb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fbr: "FBR"
        case .fbb: "FBB"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.Fulfilment.Schedule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOL_DELIVERY_PROMISE": .bolDeliveryPromise
            case "MY_DELIVERY_PROMISE": .myDeliveryPromise
            case "SHIPPING_VIA_BOL": .shippingViaBol
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bolDeliveryPromise: "BOL_DELIVERY_PROMISE"
        case .myDeliveryPromise: "MY_DELIVERY_PROMISE"
        case .shippingViaBol: "SHIPPING_VIA_BOL"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.Fulfilment {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fbr
        case fbb
        case other(String)
    }
}

extension Bol.Retailer.Fulfilment {
    public enum Schedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bolDeliveryPromise
        case myDeliveryPromise
        case shippingViaBol
        case other(String)
    }
}

extension Bol.Retailer.Fulfilment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryPromise: Hashable, Sendable, JSON.Coded {
        @Named("minimumDaysToCustomer")
        public var minimumDaysToCustomer: Int32
        @Named("maximumDaysToCustomer")
        public var maximumDaysToCustomer: Int32
        @Named("ultimateOrderTime")
        public var ultimateOrderTime: String?

        public init(minimumDaysToCustomer: Int32, maximumDaysToCustomer: Int32, ultimateOrderTime: String? = nil) {
            self.minimumDaysToCustomer = minimumDaysToCustomer
            self.maximumDaysToCustomer = maximumDaysToCustomer
            self.ultimateOrderTime = ultimateOrderTime
        }
    }
}
