public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewCondition: Hashable, Sendable, JSON.Coded {
        public var category: Bol.Retailer.NewCondition.Category

        public init(category: Bol.Retailer.NewCondition.Category) {
            self.category = category
        }
    }
}

extension Bol.Retailer.NewCondition.Category {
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

extension Bol.Retailer.NewCondition {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case secondhand
        case refurbished
        case other(String)
    }
}
