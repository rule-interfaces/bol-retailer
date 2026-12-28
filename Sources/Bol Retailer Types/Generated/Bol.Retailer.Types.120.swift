import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductDestination: Hashable, Sendable, JSON.Coded {
        @Named("destinationWarehouse")
        public var destinationWarehouse: Bol.Retailer.ProductDestinationWarehouse
        public var eans: [Bol.Retailer.Ean]

        public init(destinationWarehouse: Bol.Retailer.ProductDestinationWarehouse, eans: [Bol.Retailer.Ean]) {
            self.destinationWarehouse = destinationWarehouse
            self.eans = eans
        }
    }
}
