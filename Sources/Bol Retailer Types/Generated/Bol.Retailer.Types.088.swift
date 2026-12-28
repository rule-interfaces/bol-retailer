public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefurbishedCondition: Hashable, Sendable, JSON.Coded {
        public var category: Bol.Retailer.RefurbishedCondition.Category
        public var grade: Bol.Retailer.RefurbishedCondition.Grade
        public var margin: Bool

        public init(category: Bol.Retailer.RefurbishedCondition.Category, grade: Bol.Retailer.RefurbishedCondition.Grade, margin: Bool) {
            self.category = category
            self.grade = grade
            self.margin = margin
        }
    }
}

extension Bol.Retailer.RefurbishedCondition.Category {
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

extension Bol.Retailer.RefurbishedCondition.Grade {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "B": .b
            case "C": .c
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .b: "B"
        case .c: "C"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.RefurbishedCondition {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case secondhand
        case refurbished
        case other(String)
    }
}

extension Bol.Retailer.RefurbishedCondition {
    public enum Grade: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case b
        case c
        case other(String)
    }
}
