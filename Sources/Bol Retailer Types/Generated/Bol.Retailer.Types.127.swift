import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidReplenishmentLine: Hashable, Sendable, JSON.Coded {
        public var type: Bol.Retailer.InvalidReplenishmentLine.TypeValue
        @Named("quantityReceived")
        public var quantityReceived: Int32
        @Named("quantityInProgress")
        public var quantityInProgress: Int32
        @Named("quantityWithGradedState")
        public var quantityWithGradedState: Int32
        @Named("quantityWithRegularState")
        public var quantityWithRegularState: Int32
        @Named("quantityAnnounced")
        public var quantityAnnounced: Int32?

        public init(
            type: Bol.Retailer.InvalidReplenishmentLine.TypeValue,
            quantityReceived: Int32,
            quantityInProgress: Int32,
            quantityWithGradedState: Int32,
            quantityWithRegularState: Int32,
            quantityAnnounced: Int32? = nil
        ) {
            self.type = type
            self.quantityReceived = quantityReceived
            self.quantityInProgress = quantityInProgress
            self.quantityWithGradedState = quantityWithGradedState
            self.quantityWithRegularState = quantityWithRegularState
            self.quantityAnnounced = quantityAnnounced
        }
    }
}

extension Bol.Retailer.InvalidReplenishmentLine.TypeValue {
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

extension Bol.Retailer.InvalidReplenishmentLine {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownFbbProduct
        case unknownEanInventoryRelation
        case other(String)
    }
}
