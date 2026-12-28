public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaNorm: Hashable, Sendable, JSON.Coded {
        public var type: Bol.Retailer.BetaNorm.TypeValue
        public var condition: String
        public var value: Double

        public init(type: Bol.Retailer.BetaNorm.TypeValue, condition: String, value: Double) {
            self.type = type
            self.condition = condition
            self.value = value
        }
    }
}

extension Bol.Retailer.BetaNorm.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DYNAMIC": .dynamic
            case "FIXED": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamic: "DYNAMIC"
        case .fixed: "FIXED"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.BetaNorm {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamic
        case fixed
        case other(String)
    }
}
