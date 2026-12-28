import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStock: Hashable, Sendable, JSON.Coded {
        public var amount: Int32?
        @Named("managedByRetailer")
        public var managedByRetailer: Bool?

        public init(amount: Int32? = nil, managedByRetailer: Bool? = nil) {
            self.amount = amount
            self.managedByRetailer = managedByRetailer
        }
    }
}
