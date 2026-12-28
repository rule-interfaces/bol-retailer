import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pricing: Hashable, Sendable, JSON.Coded {
        @Named("bundlePrices")
        public var bundlePrices: [Bol.Retailer.Pricing.BundlePrices]

        public init(bundlePrices: [Bol.Retailer.Pricing.BundlePrices]) {
            self.bundlePrices = bundlePrices
        }
    }
}

extension Bol.Retailer.Pricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BundlePrices: Hashable, Sendable, JSON.Coded {
        public var quantity: Int32
        @Named("unitPrice")
        public var unitPrice: Double

        public init(quantity: Int32, unitPrice: Double) {
            self.quantity = quantity
            self.unitPrice = unitPrice
        }
    }
}
