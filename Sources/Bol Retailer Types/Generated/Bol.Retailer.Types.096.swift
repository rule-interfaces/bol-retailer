public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformanceIndicator: Hashable, Sendable, JSON.Coded {
        public var name: Bol.Retailer.PerformanceIndicator.Name
        public var type: Bol.Retailer.PerformanceIndicator.TypeValue
        public var details: Bol.Retailer.Details

        public init(name: Bol.Retailer.PerformanceIndicator.Name, type: Bol.Retailer.PerformanceIndicator.TypeValue, details: Bol.Retailer.Details) {
            self.name = name
            self.type = type
            self.details = details
        }
    }
}

extension Bol.Retailer.PerformanceIndicator.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCELLATIONS": .cancellations
            case "FULFILMENT": .fulfilment
            case "PHONE_AVAILABILITY": .phoneAvailability
            case "RESPONSE_TIME": .responseTime
            case "CASE_ITEM_RATIO": .caseItemRatio
            case "TRACK_AND_TRACE": .trackAndTrace
            case "RETURNS": .returns
            case "REVIEWS": .reviews
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancellations: "CANCELLATIONS"
        case .fulfilment: "FULFILMENT"
        case .phoneAvailability: "PHONE_AVAILABILITY"
        case .responseTime: "RESPONSE_TIME"
        case .caseItemRatio: "CASE_ITEM_RATIO"
        case .trackAndTrace: "TRACK_AND_TRACE"
        case .returns: "RETURNS"
        case .reviews: "REVIEWS"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.PerformanceIndicator.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERCENTAGE": .percentage
            case "AVERAGE": .average
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percentage: "PERCENTAGE"
        case .average: "AVERAGE"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.PerformanceIndicator {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancellations
        case fulfilment
        case phoneAvailability
        case responseTime
        case caseItemRatio
        case trackAndTrace
        case returns
        case reviews
        case other(String)
    }
}

extension Bol.Retailer.PerformanceIndicator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percentage
        case average
        case other(String)
    }
}
