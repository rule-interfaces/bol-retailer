public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductDestinationWarehouse: Hashable, Sendable, JSON.Coded {
        public var address: Bol.Retailer.ProductDestinationAddress

        public init(address: Bol.Retailer.ProductDestinationAddress) {
            self.address = address
        }
    }
}
