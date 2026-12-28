public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecondhandCondition: Hashable, Sendable, JSON.Coded {
        public var category: Bol.Retailer.SecondhandCondition.Category
        public var state: Bol.Retailer.SecondhandCondition.State
        public var comment: String?

        public init(category: Bol.Retailer.SecondhandCondition.Category, state: Bol.Retailer.SecondhandCondition.State, comment: String? = nil) {
            self.category = category
            self.state = state
            self.comment = comment
        }
    }
}

extension Bol.Retailer.SecondhandCondition.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NEW": .new
            case "SECONDHAND": .secondhand
            case "REFURBISHED": .refurbished
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "NEW"
        case .secondhand: "SECONDHAND"
        case .refurbished: "REFURBISHED"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.SecondhandCondition.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AS_NEW": .asNew
            case "GOOD": .good
            case "REASONABLE": .reasonable
            case "MODERATE": .moderate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asNew: "AS_NEW"
        case .good: "GOOD"
        case .reasonable: "REASONABLE"
        case .moderate: "MODERATE"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.SecondhandCondition {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case secondhand
        case refurbished
        case other(String)
    }
}

extension Bol.Retailer.SecondhandCondition {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asNew
        case good
        case reasonable
        case moderate
        case other(String)
    }
}
