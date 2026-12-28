public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrikeWeekReason: Hashable, Sendable, JSON.Coded {
        public var week: String
        public var reasons: [Bol.Retailer.StrikeWeekReason.Reasons]

        public init(week: String, reasons: [Bol.Retailer.StrikeWeekReason.Reasons]) {
            self.week = week
            self.reasons = reasons
        }
    }
}

extension Bol.Retailer.StrikeWeekReason.Reasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCELLATIONS": .cancellations
            case "FULFILMENT": .fulfilment
            case "HANDOVER": .handover
            case "ON_TIME": .onTime
            case "RESPONSE_TIME": .responseTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancellations: "CANCELLATIONS"
        case .fulfilment: "FULFILMENT"
        case .handover: "HANDOVER"
        case .onTime: "ON_TIME"
        case .responseTime: "RESPONSE_TIME"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.StrikeWeekReason {
    public enum Reasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancellations
        case fulfilment
        case handover
        case onTime
        case responseTime
        case other(String)
    }
}
