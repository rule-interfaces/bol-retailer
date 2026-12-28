import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentReason: Hashable, Sendable, JSON.Coded {
        public var category: Bol.Retailer.ContentReason.Category
        public var code: String
        public var description: String
        @Named("missingAttributes")
        public var missingAttributes: [Bol.Retailer.MissingAttribute]?

        public init(category: Bol.Retailer.ContentReason.Category, code: String, description: String, missingAttributes: [Bol.Retailer.MissingAttribute]? = nil) {
            self.category = category
            self.code = code
            self.description = description
            self.missingAttributes = missingAttributes
        }
    }
}

extension Bol.Retailer.ContentReason.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTENT": .content
            case "PRICE": .price
            case "STOCK": .stock
            case "SHOP_STATUS": .shopStatus
            case "SELLING_RIGHTS": .sellingRights
            case "ACCOUNT_RIGHTS": .accountRights
            case "ON_HOLD": .onHold
            case "ASSORTMENT_POLICY": .assortmentPolicy
            case "OFFER": .offer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .content: "CONTENT"
        case .price: "PRICE"
        case .stock: "STOCK"
        case .shopStatus: "SHOP_STATUS"
        case .sellingRights: "SELLING_RIGHTS"
        case .accountRights: "ACCOUNT_RIGHTS"
        case .onHold: "ON_HOLD"
        case .assortmentPolicy: "ASSORTMENT_POLICY"
        case .offer: "OFFER"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.ContentReason {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case content
        case price
        case stock
        case shopStatus
        case sellingRights
        case accountRights
        case onHold
        case assortmentPolicy
        case offer
        case other(String)
    }
}
