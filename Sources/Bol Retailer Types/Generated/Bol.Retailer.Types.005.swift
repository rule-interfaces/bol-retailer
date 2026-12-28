public import JSON

extension Bol.Retailer {
    public enum Condition: Hashable, Sendable, JSON.Coded {
        indirect case newCondition(Bol.Retailer.NewCondition)
        indirect case secondhandCondition(Bol.Retailer.SecondhandCondition)
        indirect case refurbishedCondition(Bol.Retailer.RefurbishedCondition)
        case other(JSON)
    }
}

extension Bol.Retailer.Condition {
    public static var coder: Bol.Retailer.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["category"] == .string("REFURBISHED") { return .refurbishedCondition(try Bol.Retailer.RefurbishedCondition.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("SECONDHAND") { return .secondhandCondition(try Bol.Retailer.SecondhandCondition.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("NEW") { return .newCondition(try Bol.Retailer.NewCondition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .newCondition(let value): try Bol.Retailer.NewCondition.coder.json(value)
                case .secondhandCondition(let value): try Bol.Retailer.SecondhandCondition.coder.json(value)
                case .refurbishedCondition(let value): try Bol.Retailer.RefurbishedCondition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
