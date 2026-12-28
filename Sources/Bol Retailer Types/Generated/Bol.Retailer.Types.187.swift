import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceRequestsProducts: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var quantity: Int32?
        @Named("unitPrice")
        public var unitPrice: Double?

        public init(description: String? = nil, quantity: Int32? = nil, unitPrice: Double? = nil) {
            self.description = description
            self.quantity = quantity
            self.unitPrice = unitPrice
        }
    }
}
