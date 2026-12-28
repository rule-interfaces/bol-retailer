public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReducedInvalidReplenishmentLine: Hashable, Sendable, JSON.Coded {
        public var type: Bol.Retailer.ReducedInvalidReplenishmentLine.TypeValue

        public init(type: Bol.Retailer.ReducedInvalidReplenishmentLine.TypeValue) {
            self.type = type
        }
    }
}

extension Bol.Retailer.ReducedInvalidReplenishmentLine.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN_FBB_PRODUCT": .unknownFbbProduct
            case "UNKNOWN_EAN_INVENTORY_RELATION": .unknownEanInventoryRelation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknownFbbProduct: "UNKNOWN_FBB_PRODUCT"
        case .unknownEanInventoryRelation: "UNKNOWN_EAN_INVENTORY_RELATION"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.ReducedInvalidReplenishmentLine {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownFbbProduct
        case unknownEanInventoryRelation
        case other(String)
    }
}
