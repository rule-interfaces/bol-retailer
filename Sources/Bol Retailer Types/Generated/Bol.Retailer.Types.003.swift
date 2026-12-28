import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BundlePrice: Hashable, Sendable, JSON.Coded {
        public var quantity: Int32?
        @Named("unitPrice")
        public var unitPrice: Double?

        public init(quantity: Int32? = nil, unitPrice: Double? = nil) {
            self.quantity = quantity
            self.unitPrice = unitPrice
        }
    }
}
