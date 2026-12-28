public import JSON

extension Bol.Retailer {
    public enum Reason: Hashable, Sendable, JSON.Coded {
        indirect case contentReason(Bol.Retailer.ContentReason)
        indirect case pricingReason(Bol.Retailer.PricingReason)
        indirect case stockReason(Bol.Retailer.StockReason)
        indirect case shopStatusReason(Bol.Retailer.ShopStatusReason)
        indirect case sellingRightsReason(Bol.Retailer.SellingRightsReason)
        indirect case accountRightsReason(Bol.Retailer.AccountRightsReason)
        indirect case onHoldReason(Bol.Retailer.OnHoldReason)
        indirect case assortmentPolicyReason(Bol.Retailer.AssortmentPolicyReason)
        indirect case offerReason(Bol.Retailer.OfferReason)
        case other(JSON)
    }
}

extension Bol.Retailer.Reason {
    public static var coder: Bol.Retailer.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["category"] == .string("CONTENT") { return .contentReason(try Bol.Retailer.ContentReason.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("PRICE") { return .pricingReason(try Bol.Retailer.PricingReason.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("STOCK") { return .stockReason(try Bol.Retailer.StockReason.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("SHOP_STATUS") { return .shopStatusReason(try Bol.Retailer.ShopStatusReason.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("SELLING_RIGHTS") { return .sellingRightsReason(try Bol.Retailer.SellingRightsReason.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("ACCOUNT_RIGHTS") { return .accountRightsReason(try Bol.Retailer.AccountRightsReason.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("ON_HOLD") { return .onHoldReason(try Bol.Retailer.OnHoldReason.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("ASSORTMENT_POLICY") { return .assortmentPolicyReason(try Bol.Retailer.AssortmentPolicyReason.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("OFFER") { return .offerReason(try Bol.Retailer.OfferReason.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .contentReason(let value): try Bol.Retailer.ContentReason.coder.json(value)
                case .pricingReason(let value): try Bol.Retailer.PricingReason.coder.json(value)
                case .stockReason(let value): try Bol.Retailer.StockReason.coder.json(value)
                case .shopStatusReason(let value): try Bol.Retailer.ShopStatusReason.coder.json(value)
                case .sellingRightsReason(let value): try Bol.Retailer.SellingRightsReason.coder.json(value)
                case .accountRightsReason(let value): try Bol.Retailer.AccountRightsReason.coder.json(value)
                case .onHoldReason(let value): try Bol.Retailer.OnHoldReason.coder.json(value)
                case .assortmentPolicyReason(let value): try Bol.Retailer.AssortmentPolicyReason.coder.json(value)
                case .offerReason(let value): try Bol.Retailer.OfferReason.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
